From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacspeak: 58.0 -> 59.0
Date: Wed, 28 Feb 2024 12:48:30 +0000
Message-ID: <291953.rc1505910437@nixpkgs.nixlore.dev>
In-Reply-To: <291953.rc1505579705@nixpkgs.nixlore.dev>
References: <291953@nixpkgs.nixlore.dev> <291953.rc1505579705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291953#discussion_r1505910437
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacspeak/package.nix b/pkgs/by-name/em/emacspeak/package.nix
> @@ -1,34 +1,38 @@
> [...]
> +, stdenv
>  , tcl
>  , tclx
> -, espeak-ng
>  }:
>  
> -stdenv.mkDerivation rec {
> +assert lib.versionAtLeast emacs.version "29";

Broken does not merely mean that the build will not complete. It can also mean that the package won't work as expected at runtime, even if it builds fine.

Declaring a package as "broken" is the standard method of communicating that a package does not function. Please use that instead of a custom assertion.
