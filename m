From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 18 Aug 2024 14:53:59 +0000
Message-ID: <333545.rc1720994410@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1720977656@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1720977656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1720994410
X-GitHub-Login: beardhatcode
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

The problem is that the package in the apps.json of nextcloud expects that it is in a writable filesystem. And then at first run it downloads some more stuff, the 2 sources need to be aligned, therefore I would keep it out of the apps.json (also making it clear that it is a special case app).
