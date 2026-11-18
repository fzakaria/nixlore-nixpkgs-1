From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:23:08 +0000
Message-ID: <560397.rc4620267435@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.40d3fb8ef1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4620267435
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118202308.UrBACNsoeV9_ORWN_qHc_cacYXccoXTWyfvqJ-7jzNM@z>

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -179,65 +273,112 @@ in
> [...]
> +        CapabilityBoundingSet = "";
> +        SystemCallFilter = [ "@system-service" ];
> +
> +        ReadOnlyPaths = [ configFile ];
> +        ReadWritePaths = [
> +          cfg.dataDir
> +        ]
> +        ++ lib.optionals (cfg.settings.server ? downloadsPath) [ cfg.settings.server.downloadsPath ];

`backupPath` also needs to be a part of the RW paths. Not having this breaks backups.
