From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 16:38:22 +0000
Message-ID: <354535.rc1845062782@nixpkgs.nixlore.dev>
In-Reply-To: <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1845062782
X-GitHub-Login: wolfgangwalther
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

Seems like instead of this, I can just remove the `mkdir -p -m 0700 $out` further down...

... but I can also do so without all those changes and the structuredAttrs=false hello example still passes.

So not sure what this mkdir is supposed to do in the first place?
