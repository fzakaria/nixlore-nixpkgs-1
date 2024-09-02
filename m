From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: use meta.badPlatforms instead of assert
Date: Mon, 02 Sep 2024 04:04:47 +0000
Message-ID: <338858.rc1740300351@nixpkgs.nixlore.dev>
In-Reply-To: <338858.rc1740271070@nixpkgs.nixlore.dev>
References: <338858@nixpkgs.nixlore.dev> <338858.rc1740271070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338858#discussion_r1740300351
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gdb/default.nix b/pkgs/development/tools/misc/gdb/default.nix
> @@ -156,6 +155,9 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.gpl3Plus;
>  
>      platforms = with lib.platforms; linux ++ cygwin ++ freebsd ++ darwin;
> +    # upstream does not support targeting aarch64-darwin;
> +    # see https://inbox.sourceware.org/gdb/3185c3b8-8a91-4beb-a5d5-9db6afb93713@Spark/
> +    badPlatforms = lib.optionals (stdenv.targetPlatform.system == "aarch64-darwin") meta.platforms;

It seems both ([1](https://github.com/NixOS/nixpkgs/blob/b79ce4c43f9117b2912e7dbc68ccae4539259dda/pkgs/development/cuda-modules/tensorrt/fixup.nix#L110), [2](https://github.com/NixOS/nixpkgs/blob/b79ce4c43f9117b2912e7dbc68ccae4539259dda/pkgs/development/cuda-modules/setup-hooks/extension.nix#L51)) are used; either way this isn't communicating to the user that the _host_ platform has nothing to do with it, and it's a problem with the _target_ platform. I'm partial to your suggestion because it's clearer when trying to build `gdb` without cross compilation on `aarch64-darwin`. However, that implementation is not correct on certain edge cases (let me stress I can't imagine actually doing this, but still):
```
$ nix-instantiate --eval --expr 'with import ./. { system="aarch64-darwin"; crossSystem="aarch64-darwin"; }; lib.meta.availableOn { system = "x86_64-linux"; } gdb'
true # incorrect
```

In any case, I'm not satisfied with the lack of explanation given to the user, but I couldn't find a way to defer evaluation of a `warn` to only execute if the `meta` check actually failed. Any ideas?
