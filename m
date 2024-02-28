From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacspeak: 58.0 -> 59.0
Date: Wed, 28 Feb 2024 21:06:08 +0000
Message-ID: <291953.rc1506665247@nixpkgs.nixlore.dev>
In-Reply-To: <291953.rc1505579705@nixpkgs.nixlore.dev>
References: <291953@nixpkgs.nixlore.dev> <291953.rc1505579705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291953#discussion_r1506665247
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

> It makes no sense, e.g., to consider Linux 3.x as broken because it does not compile on [GCC < 4](https://www.kernel.org/doc/html/next/process/changes.html).

If that was a likely configuration, yes, yes it would.

> Nonetheless, I will remove this commit.

That was not my intent. It's important to inform the user of breaking changes whenever possible.
