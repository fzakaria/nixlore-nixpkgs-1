From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Tue, 02 Apr 2024 19:00:29 +0000
Message-ID: <277368.rc1548426330@nixpkgs.nixlore.dev>
In-Reply-To: <277368.rc1437797934@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.rc1437797934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1548426330
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-signal.nix b/nixos/modules/services/matrix/mautrix-signal.nix
> @@ -0,0 +1,208 @@
> [...]
> +        umask $old_umask
> +      '';
> +
> +      serviceConfig = {
> +        User = "mautrix-signal";
> +        Group = "mautrix-signal";
> +        EnvironmentFile = cfg.environmentFile;
> +        StateDirectory = baseNameOf dataDir;

no systemd expects only a path relative to /var/lib.
