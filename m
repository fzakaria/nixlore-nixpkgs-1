From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 20 Jul 2025 04:13:21 +0000
Message-ID: <424188.rc2217559933@nixpkgs.nixlore.dev>
In-Reply-To: <424188.rc2217559274@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.rc2217559274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2217559933
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,168 @@
> [...]
> +          ReadWritePaths = cfg.dataDir;
> +          ProtectHostname = "yes";
> +          ProtectClock = "yes";
> +        };
> +      };
> +      tmpfiles.settings.rustical."${cfg.dataDir}.d" = mkIf (cfg.dataDir != "/var/lib/rustical") {
> +        mode = "0755";
> +      };

notice `rustical."${cfg.dataDir}.d"` vs `rustical."${cfg.dataDir}".d`
