From: "figboy9" <figboy9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add veilid module
Date: Sun, 22 Sep 2024 09:32:05 +0000
Message-ID: <330585.rc1770340608@nixpkgs.nixlore.dev>
In-Reply-To: <330585.rc1769594270@nixpkgs.nixlore.dev>
References: <330585@nixpkgs.nixlore.dev> <330585.rc1769594270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330585#discussion_r1770340608
X-GitHub-Login: figboy9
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

/var/db was referenced from the [config](https://gitlab.com/veilid/veilid/-/blob/main/package/linux/veilid-server.conf?ref_type=heads#L27) included in the rpm and deb packages and from the example [config](https://gitlab.com/veilid/veilid/-/blob/main/doc/config/veilid-dev-node-config?ref_type=heads#L36) in the documentation.
/var/lib is also fine.
