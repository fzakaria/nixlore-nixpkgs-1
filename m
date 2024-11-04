From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: proper syntax for Windows patches
Date: Mon, 04 Nov 2024 16:05:50 +0000
Message-ID: <351010.rc1827985722@nixpkgs.nixlore.dev>
In-Reply-To: <351010.rc1827375925@nixpkgs.nixlore.dev>
References: <351010@nixpkgs.nixlore.dev> <351010.rc1827375925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351010#discussion_r1827985722
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -310,12 +310,28 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
>      };
> -  in [
> -    "${mingw-patch}/*.patch"
> -  ]);
> +  in (
> +    builtins.map (f: "${mingw-patch}/${f}")
> +    [
> +      # The other patches in that repo are already applied to 3.11.10

Indeed. Fedora mingw-python is still on 3.11.9 while we are on 3.11.10 which has the CVE patches included in the Fedora patchset already upstream. I also tried applying those patches to 3.12.0 but there were too many changes in Python for them to apply cleanly (namely dropping setup.py and distutils from 3.12).
