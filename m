From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 18:03:26 +0000
Message-ID: <380731.rc2424718043@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2424715246@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2424715246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2424718043
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        WorkingDirectory = cfg.dataDir;
> +        StateDirectory = baseNameOf cfg.dataDir;
> +        RuntimeDirectory = baseNameOf cfg.dataDir;
> +        ReadWritePaths = cfg.dataDir;
> +
> +        DynamicUser = true;

While we're at it, did you create your superuser through the cli tool, or is there some other way around?
