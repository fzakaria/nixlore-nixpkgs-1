From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv/ndk-bundle: fix auto-patching and mandate its success.
Date: Thu, 04 Jan 2024 08:05:02 +0000
Message-ID: <278658.rc1441444966@nixpkgs.nixlore.dev>
In-Reply-To: <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
References: <278658@nixpkgs.nixlore.dev> <278658.patch.e4de24f4ddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278658#discussion_r1441444966
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/ndk-bundle/default.nix b/pkgs/development/mobile/androidenv/ndk-bundle/default.nix
> @@ -11,22 +11,37 @@ deployAndroidPackage rec {
> [...]
> -    find toolchains -type d -name bin -or -name lib64 | while read dir; do
> -      autoPatchelf "$dir"
> -    done
> +    if [ -d $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/python3/lib ]; then
> +      addAutoPatchelfSearchPath $out/libexec/android-sdk/ndk-bundle/toolchains/llvm/prebuilt/linux-x86_64/python3/lib
> +    fi
> +
> +    # find toolchains -type d -name bin -or -name lib | while read dir; do

@eddyb asked me to -1 so this doesn't get merged until this bit is sorted out, so here's a -1.
