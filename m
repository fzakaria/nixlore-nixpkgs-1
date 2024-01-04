From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv/ndk-bundle: fix auto-patching and mandate its success.
Date: Thu, 04 Jan 2024 08:01:55 +0000
Message-ID: <278658.rc1441441924@nixpkgs.nixlore.dev>
In-Reply-To: <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
References: <278658@nixpkgs.nixlore.dev> <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278658#discussion_r1441441924
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -11,22 +11,37 @@ deployAndroidPackage rec {
> [...]
> -    done
> +    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/python3/lib ]; then
> +      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/python3/lib
> +    fi
> +
> +    # find toolchains -type d -name bin -or -name lib | while read dir; do
> +    #   autoPatchelf "$dir"
> +    # done

I should remove instead of just commenting out, this `find` loop, but I am worried I don't understand something here, because `toolchains/llvm/prebuilt/linux-x86_64` is the only thing in `toolchains` AFAICT, and so shouldn't `autoPatchelf toolchains/llvm/prebuilt/linux-x86_64` and autoPatchelf toolchains` be equivalent?

And then the `find` *filters down* the recursion `autoPatchelf` will do. So I don't understand why the old loop I commented out would try to patch Android `.so`s, but `autoPatchelf toolchains/llvm/prebuilt/linux-x86_64` is fine?
