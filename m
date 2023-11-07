From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] powerdns-admin: fix build
Date: Tue, 07 Nov 2023 10:34:29 +0000
Message-ID: <264232.rc1384711863@nixpkgs.nixlore.dev>
In-Reply-To: <264232.patch.06feb44c1ab1@nixpkgs.nixlore.dev>
References: <264232@nixpkgs.nixlore.dev> <264232.patch.06feb44c1ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264232#discussion_r1384711863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
> @@ -95,6 +101,16 @@ in stdenv.mkDerivation {
> [...]
> +    # Run code before app.run() instead
> +    substituteInPlace run.py \
> +      --replace 'from powerdnsadmin import create_app' 'from powerdnsadmin import create_app
> +    from .powerdnsadmin.routes.index import register_modules' \
> +      --replace 'app = create_app()' 'app = create_app()
> +        with app.app_context():
> +            register_modules()'
> +    ${all_post_patch}

We are accumulating a rather large amount of substituteInPlace here which change code. We should really convert them to patches to notice breakages and changes in the code immediately.
