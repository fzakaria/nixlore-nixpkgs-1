From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nipap: init at v0.32.7
Date: Sun, 22 Jun 2025 22:04:05 +0000
Message-ID: <417076.rc2160505813@nixpkgs.nixlore.dev>
In-Reply-To: <417076.rc2155526157@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev> <417076.rc2155526157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076#discussion_r2160505813
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nipap.nix b/nixos/modules/services/web-apps/nipap.nix
> @@ -0,0 +1,330 @@
> [...]
> +      (lib.mkIf (cfg.user == defaultUser) {
> +        users.users."${defaultUser}" = {
> +          isSystemUser = true;
> +          group = defaultUser;
> +          home = dataDir;
> +        };
> +        users.groups."${defaultUser}" = { };
> +      })

I tried DynamicUser; there are some annoying file ownership bits which make using a 'real' user easier here for now (we need the data dir to exist at the right times, including outside the timings of the systemd units which would hold the DynamicUser alive, such as if the units won't start and you want to manually invoke some of the tooling)
