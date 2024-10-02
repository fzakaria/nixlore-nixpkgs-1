From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ooklaserver: init module
Date: Wed, 02 Oct 2024 19:24:55 +0000
Message-ID: <345917.rc1785118905@nixpkgs.nixlore.dev>
In-Reply-To: <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
References: <345917@nixpkgs.nixlore.dev> <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345917#discussion_r1785118905
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ooklaserver.nix b/nixos/modules/services/misc/ooklaserver.nix
> @@ -0,0 +1,201 @@
> [...]
> +          ProtectSystem = "strict";
> +          ProtectHome = true;
> +          ProtectProc = "invisible";
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = "@system-service";
> +          SystemCallErrorNumber = "EPERM";
> +          LockPersonality = true;
> +          NoNewPrivileges = true;

`PrivateTmp`, `NoNewPrivileges` and `ProtectSystem` are implied by `DynamicUser`, but I think it is fine to be explicit.
