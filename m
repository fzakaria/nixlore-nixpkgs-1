From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv.composeAndroidPackages produces broken emulator on aarch64-darwin
Date: Fri, 29 Nov 2024 14:18:42 +0000
Message-ID: <359918.c2507910161@nixpkgs.nixlore.dev>
In-Reply-To: <359918@nixpkgs.nixlore.dev>
References: <359918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359918#issuecomment-2507910161
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I didn't get the question in the first place! It's not reproducible in NixOS or even on my old x86_64 Mac! I got
> 
> ```
> $ result/libexec/android-sdk/emulator/emulator
> INFO    | Storing crashdata in: /tmp/android-hadi/emu-crash-35.1.4.db, detection is enabled for process: 137289
> INFO    | Android emulator version 35.1.4.0 (build_id 11672324) (CL:N/A)
> ERROR   | No AVD specified. Use '@foo' or '-avd foo' to launch a virtual device named 'foo'
> ```

you need to be running on `aarch64-darwin` (macos with m1/m2/m3 processors) in order to reproduce it
and even then, just running the executable with `result/libexec/android-sdk/emulator/emulator` would not result in a crash. It only happens once you actually attempt to start an emulator device, for example: 

```
avdmanager create avd -d pixel_xl --name my-device -k 'system-images;android35;google_apis_playstore_ps16k;arm64-v8a'
emulator @my-device
```

Regardless, I believe I found the root cause: the repo.json in nixpkgs does not contain links to aarch64 binaries for the emulator (I guess the assumption was that these were universal binaries, which they are not)

https://github.com/NixOS/nixpkgs/blob/74831549826cb12b58952e92b6827e2e2110b25f/pkgs/development/mobile/androidenv/repo.json#L14790-L14808

as opposed to android-nixpkgs:

https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels/stable/default.nix#L2975-L2995

you an see in the link above that `darwin_x64` and `darwin_aarch64` links have different hashes (which is not the same for [cmake](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels/stable/default.nix#L2322-L2329), which is probably a universal binary). 

Unfortunately don't know how we could get our hands on the correct URLs for aarch64 binaries, since the `repository2-1.xml` endpoint used in [fetchrepo.sh](https://github.com/NixOS/nixpkgs/blob/74831549826cb12b58952e92b6827e2e2110b25f/pkgs/development/mobile/androidenv/fetchrepo.sh) does not return those, and android-nixpkgs uses [kotlin android sdk](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/nix-android-repo/src/main/kotlin/Repo.kt) to fetch the package manifests, and it's not clear where it downloads them from
