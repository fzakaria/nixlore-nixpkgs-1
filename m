From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimme-aws-creds: fix build override fido2 dependency
Date: Thu, 29 Aug 2024 07:34:24 +0000
Message-ID: <324373.rc1735714888@nixpkgs.nixlore.dev>
In-Reply-To: <324373.patch.945fe9d4941b@nixpkgs.nixlore.dev>
References: <324373@nixpkgs.nixlore.dev> <324373.patch.945fe9d4941b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324373#discussion_r1735714888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -13,12 +13,15 @@ let
> [...]
>          version = "0.9.3";
> -        format = "setuptools";
>          src = fetchPypi {
>            inherit (oldAttrs) pname;
>            inherit version;
>            hash = "sha256-tF6JphCc/Lfxu1E3dqotZAjpXEgi+DolORi5RAg0Zuw=";
>          };
> +        build-system = [ super.setuptools-scm ];

Same as above
