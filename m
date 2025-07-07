From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] froide-govplan: 0-unstable-2025-01-27 -> 0-unstable-2025-06-25
Date: Mon, 07 Jul 2025 14:01:57 +0000
Message-ID: <422026.rc2190210946@nixpkgs.nixlore.dev>
In-Reply-To: <422026.patch.30b46a50bc1b@nixpkgs.nixlore.dev>
References: <422026@nixpkgs.nixlore.dev> <422026.patch.30b46a50bc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422026#discussion_r2190210946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
> @@ -162,7 +162,17 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -      django-allauth
> +      # django-allauth version 65.9.X not yet supported
> +      # See https://github.com/paperless-ngx/paperless-ngx/issues/10336
> +      (django-allauth.overrideAttrs (
> +        new: prev: {
> +          version = "65.7.0";
> +          src = prev.src.override {
> +            tag = "65.7.0";

```suggestion
        new: prev: rec {
          version = "65.7.0";
          src = prev.src.override {
            tag = version;
```
