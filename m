From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add veilid module
Date: Sat, 21 Sep 2024 15:07:26 +0000
Message-ID: <330585.rc1769594270@nixpkgs.nixlore.dev>
In-Reply-To: <330585.patch.56f8f810aeed@nixpkgs.nixlore.dev>
References: <330585@nixpkgs.nixlore.dev> <330585.patch.56f8f810aeed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330585#discussion_r1769594270
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
> @@ -0,0 +1,227 @@
> [...]
> +  pkgs,
> +  lib,
> +  ...
> +}:
> +with lib;
> +let
> +  cfg = config.services.veilid;
> +  dataDir = "/var/db/veilid-server";

Why `/var/db` instead of `/var/lib`?

I'm not sure what the rules are but on my desktop, I only have 1 folder in db (`dhcpcd`), while I have 34 in lib.
