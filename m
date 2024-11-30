From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sat, 30 Nov 2024 12:44:20 +0000
Message-ID: <360151.rc1864243434@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1863821822@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1863821822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1864243434
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
> @@ -15331,15 +18252,91 @@
> [...]
> +            "url": "https://dl.google.com/android/repository/emulator-linux_x64-12658423.zip"
> +          },
> +          {
> +            "os": "macosx",
> +            "sha1": "88d045da40b76e9ff0893c4b477866bf0119ecd1",
> +            "size": 320263693,
> +            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-12658423.zip"
> +          },

we're getting problem, but I think we still have some issues:
1. we are missing x86_64-darwin versions of the emulator in [repo.json.](https://github.com/NixOS/nixpkgs/blob/a7927a90b7c16703a01189693639366ec4f31132/pkgs/development/mobile/androidenv/repo.json#L18857-L18879) (compare that to [android-nixpkgs](https://github.com/tadfisher/android-nixpkgs/blob/6fc652b651d3cd2c7d40f1f6a40630041cc0687a/channels/beta/default.nix#L3005-L3021) which has 4 entries).
2. seem like "arch" is missing for some versions of emulator (and maybe other packades) in `repo.json`, for example it's present [here](https://github.com/NixOS/nixpkgs/blob/a7927a90b7c16703a01189693639366ec4f31132/pkgs/development/mobile/androidenv/repo.json#L18737-L18760) but missing [here](https://github.com/NixOS/nixpkgs/blob/a7927a90b7c16703a01189693639366ec4f31132/pkgs/development/mobile/androidenv/repo.json#L18700-L18719)

consequence of point 1 is that we get correct binary on aarch64-darwin as can be seen in [this test run](https://github.com/rhinofi/android-nixpkgs-test/actions/runs/12096436144/job/33730732869)) 

![image](https://github.com/user-attachments/assets/86cf88f5-ba71-423b-aa6a-ab2d218deea9)


but get a build (or rather evaluation) failure x86_64-darwin (see [here](https://github.com/rhinofi/android-nixpkgs-test/actions/runs/12096436145/job/33730732850))
 
consequence of point 2 is that for some versions of emulator (35.1.4) we're get the old behaviour
