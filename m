From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Wed, 28 Aug 2024 10:00:39 +0000
Message-ID: <333545.rc1734373593@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1720977656@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1720977656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1734373593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/default.nix b/pkgs/servers/nextcloud/packages/default.nix
> @@ -23,6 +23,9 @@ let packages = self:
> [...]
>        }) {};
>  
> +
> +    recognize = (pkgs.callPackage ./adapted/nextcloud-app-recognize.nix { });
> +
>    } // lib.mapAttrs (type: pkgs:
>      lib.makeExtensible (_: lib.mapAttrs (pname: data: self.mkNextcloudDerivation { inherit pname; inherit data; }) pkgs))
>      generatedJson;

We should download those files at build time if possible.
We can verify if the right version was downloaded with grep or so.
