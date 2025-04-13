From: "pta2002" <pta2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 13 Apr 2025 11:34:42 +0000
Message-ID: <262427.rc2041104794@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2041104794
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,756 @@
> [...]
> +    users.users.homebridge = {
> +      home = cfg.userStoragePath;
> +      createHome = true;
> +      group = "homebridge";
> +      # Necessary so that this user can run journalctl
> +      extraGroups = [ "systemd-journal" ];
> +      isSystemUser = true;
> +    };

Add `user`/`group` options to configure this (and use that for the `username` setting in the Homebridge config JSON, if that's what it's for).
