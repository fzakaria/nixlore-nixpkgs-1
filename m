From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Fri, 08 Nov 2024 18:01:11 +0000
Message-ID: <354535.rc1834853330@nixpkgs.nixlore.dev>
In-Reply-To: <354535.rc1834813333@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.rc1834813333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1834853330
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -233,6 +236,8 @@ rec {
>  
>  
>    vmRunCommand = qemuCommand: writeText "vm-run" ''
> +    [ -f "''${NIX_ATTRS_SH_FILE-}" ] && source "$NIX_ATTRS_SH_FILE"

> Is it safe to assume that there won't be error when sourcing "$NIX_ATTRS_SH_FILE"?

This file is supplied by Nix and stdenv assumes it to be OK (everything else would be a Nix bug I'd argue), so I'd answer with yes.
