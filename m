From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pulumi: 3.122.0 -> 3.152.0
Date: Mon, 17 Feb 2025 09:58:16 +0000
Message-ID: <382594.rc1957941974@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594#discussion_r1957941974
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/with-packages.nix b/pkgs/by-name/pu/pulumi/with-packages.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pulumiPackages,
> +  makeBinaryWrapper,
> +}:
> +let
> +  version = lib.getVersion pulumi;
> +in
> +f:
> +# Symlink Pulumi plugin executables to the same directory as Pulumi executable.

Hm, pulumi-yaml expects _resource_ provider schema file in the parent directory of the executable. E.g. `$out/schema-postgresql.json` for `$out/bin/pulumi-resource-postgresql`. So `withPackages` needs a few more tweaks.
