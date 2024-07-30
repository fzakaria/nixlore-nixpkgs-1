From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebeat: Improve options
Date: Tue, 30 Jul 2024 12:56:15 +0000
Message-ID: <322425.rc1696917164@nixpkgs.nixlore.dev>
In-Reply-To: <322425.patch.24697a5f4600@nixpkgs.nixlore.dev>
References: <322425@nixpkgs.nixlore.dev> <322425.patch.24697a5f4600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322425#discussion_r1696917164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
> @@ -41,23 +47,28 @@ in
> [...]
> -          options = {
> -            type = mkOption {
> -              type = types.str;
> -              default = name;
> -              description = ''
> -                The input type.
> +        default = { };
> +        type = types.attrsOf (

I don't think the module system will now properly merge this.

I think this could be similar to https://github.com/NixOS/nixpkgs/commit/490ba58dd7a5687a5cde953161a5bcb198261012 but not fully sure.
