From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Sat, 24 Feb 2024 15:26:25 +0000
Message-ID: <276695.rc1501586377@nixpkgs.nixlore.dev>
In-Reply-To: <276695.rc1486454420@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev> <276695.rc1486454420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#discussion_r1501586377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -30,6 +32,16 @@ let
> [...]
> +        patches =
> +          # Adding the possibility to configure an immutable configuration dir via `AZURE_IMMUTABLE_DIR`.
> +          # This enables us to place configuration files that alter the behavior of the CLI in the Nix store.
> +          #
> +          # This is a downstream patch without an commit or PR upstream.
> +          # There is an issue to discuss possible solutions upstream:
> +          # https://github.com/Azure/azure-cli/issues/28093
> +          lib.optional withImmutableConfig ./0001-optional-immutable-configuration-dir.patch

> Are you suggesting to just always apply it?

Yes, I think that would be a lot easier
