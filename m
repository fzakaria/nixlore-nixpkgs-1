From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-signal: add module
Date: Thu, 28 Dec 2023 17:28:22 +0000
Message-ID: <277368.rc1437797934@nixpkgs.nixlore.dev>
In-Reply-To: <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
References: <277368@nixpkgs.nixlore.dev> <277368.patch.346d23fdf267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277368#discussion_r1437797934
X-GitHub-Login: cyclic-pentane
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

why do we need `baseNameOf` here? shouldn't it just be `dataDir`?
