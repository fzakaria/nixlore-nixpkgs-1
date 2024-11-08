From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM: fix for structured attrs
Date: Fri, 08 Nov 2024 17:32:44 +0000
Message-ID: <354535.rc1834813333@nixpkgs.nixlore.dev>
In-Reply-To: <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
References: <354535@nixpkgs.nixlore.dev> <354535.patch.97ed6b4565e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354535#discussion_r1834813333
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -233,6 +236,8 @@ rec {
>  
>  
>    vmRunCommand = qemuCommand: writeText "vm-run" ''
> +    [ -f "''${NIX_ATTRS_SH_FILE-}" ] && source "$NIX_ATTRS_SH_FILE"

Is it safe to assume that there won't be error when sourcing `"$NIX_ATTRS_SH_FILE"`?

Executing inside the `if` structure will stop the build upon errors:
```suggestion
    if [ -f "''${NIX_ATTRS_SH_FILE-}" ]; then
      source "$NIX_ATTRS_SH_FILE"
    fi
```
