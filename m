From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 18 Aug 2024 13:31:56 +0000
Message-ID: <333545.rc1720977656@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.0479e6ee9624@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.0479e6ee9624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1720977656
X-GitHub-Login: Ma27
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

Right below the line here there's an extend. Would it be an option to add `recognize` to the JSON and do the necessary overrides there?

Would have the nice side-efffect that it's updated along with all other apps.

See also https://github.com/NixOS/nixpkgs/pull/328634 for related changes.
