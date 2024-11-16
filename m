From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Sat, 16 Nov 2024 16:43:10 +0000
Message-ID: <354535.rc1845068590@nixpkgs.nixlore.dev>
In-Reply-To: <354535.rc1845062782@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.rc1845062782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1845068590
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

Yeah, again one of the lines that are not changed, so can't comment on it.

In the same function there is this `mkdir` line mentioned above. This has the reference to `$out`, which causes the build with structuredAttrs to break initially. Then you come in and provide out via the code I commented on. But if we remove the reference to $out (which I am not sure we can, but nothing broke for me), then we also don't need the change here.
