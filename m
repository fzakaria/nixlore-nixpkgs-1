From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] froide-govplan: 0-unstable-2025-01-27 -> 0-unstable-2025-06-25
Date: Mon, 07 Jul 2025 13:58:13 +0000
Message-ID: <422026.rc2190202653@nixpkgs.nixlore.dev>
In-Reply-To: <422026.r2993999649@nixpkgs.nixlore.dev>
References: <422026@nixpkgs.nixlore.dev> <422026.r2993999649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422026#discussion_r2190202653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
> @@ -45,7 +45,18 @@ buildPythonPackage rec {
> [...]
> -    fido2
> +    # FIDO2 version 2.X not yet supported
> +    # See https://github.com/venth/aws-adfs/issues/442
> +    (fido2.overrideAttrs (
> +      new: prev: {
> +        version = "1.2.0";
> +        src = prev.src.override {
> +          version = "1.2.0";

```suggestion
      new: prev: rec {
        version = "1.2.0";
        src = prev.src.override {
          inherit version;
```
