From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:32:12 +0000
Message-ID: <318727.rc1665264433@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.90e07d3e559b@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.90e07d3e559b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665264433
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
> @@ -4,34 +4,29 @@
> [...]
> -  python = python3.override {
> -    packageOverrides = self: super: {
> -      django = super.django_3;
> +  python = python3.override (lib.optionalAttrs (!builtins.isNull seafile-server-override) {
> +    packageOverrides = final: prev: {
> +      seaserv = prev.toPythonModule (seafile-server-override.override {
> +        python3 = prev.python;
> +      });

```suggestion
```

this is a bit complex to account for overrides here to me
