From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Avoid top-level `with ...;` in several packages in `pkgs/tools/`
Date: Thu, 28 Mar 2024 01:52:58 +0000
Message-ID: <299284.rc1542218139@nixpkgs.nixlore.dev>
In-Reply-To: <299284.patch.528674a203d0@nixpkgs.nixlore.dev>
References: <299284@nixpkgs.nixlore.dev> <299284.patch.528674a203d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299284#discussion_r1542218139
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bepasty/default.nix b/pkgs/tools/misc/bepasty/default.nix
> @@ -18,10 +19,41 @@ let
> [...]
>  
> -#We need to use buildPythonPackage here to get the PYTHONPATH build correctly.
> -#This is needed for services.bepasty
> -#https://github.com/NixOS/nixpkgs/pull/38300
> -in with bepastyPython.pkgs; buildPythonPackage rec {
> +  inherit (lib) licenses maintainers;
> +
> +  inherit (bepastyPython.pkgs)

Hm no, quite clearly I'd put the `with bepastyPython.pkgs;` in front of the `buildInputs` (and such) lists. If you want to be fancy, you can do some `attrValues { inherit (...) ...; }`, but that amounts to the same thing in this particular case.
