From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openshot-qt: 3.0.0 -> 3.1.1
Date: Thu, 30 Nov 2023 09:29:47 +0000
Message-ID: <270726.rc1410394406@nixpkgs.nixlore.dev>
In-Reply-To: <270726.patch.f65b9438ffb8@nixpkgs.nixlore.dev>
References: <270726@nixpkgs.nixlore.dev> <270726.patch.f65b9438ffb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270726#discussion_r1410394406
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/libopenshot.nix b/pkgs/applications/video/openshot-qt/libopenshot.nix
> @@ -60,29 +60,31 @@ stdenv.mkDerivation rec {
> [...]
>  
>    doCheck = false;
>  
>    cmakeFlags = [
> -    "-DENABLE_RUBY=OFF"
> -    "-DPYTHON_MODULE_PATH=${python3.sitePackages}"
> +    (lib.cmakeBool "ENABLE_RUBY" false)
> +    (lib.cmakeOptionType "filepath" python3.sitePackages)

`lib.cmakeOptionType` takes three arguments: `type`, `feature` and `value`. Since only two are being passed, the result is a function not a string, thus, the [ofborg eval error](https://gist.github.com/GrahamcOfBorg/3fb9a2428b4ca0d080f82f53be826668) regarding not being able to coerce a function into a string.

Could you please add the `feature` between the `type` (`filepath`) and the `value` (`python3.sitePackages`)?
