From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 16:41:12 +0000
Message-ID: <354535.rc1845066302@nixpkgs.nixlore.dev>
In-Reply-To: <354535.rc1845062782@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.rc1845062782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1845066302
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -233,6 +240,10 @@ rec {
>  
>  
>    vmRunCommand = qemuCommand: writeText "vm-run" ''
> +    if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
> +      source "$NIX_ATTRS_SH_FILE"
> +    fi
> +    source $stdenv/setup

I think you might be on the wrong line re. `mkdir`. Which part of the change are you talking about?
