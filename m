From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Fri, 05 Jul 2024 22:11:57 +0000
Message-ID: <318727.rc1667185934@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1665264433@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1665264433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1667185934
X-GitHub-Login: melvyn2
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

This was a workaround for `makePythonPath` ignoring the module if it wasn't part of the python package set. I'll leave this open because the current workaround isn't great either.
