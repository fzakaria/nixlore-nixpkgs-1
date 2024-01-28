From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/transfer-sh: init
Date: Sun, 28 Jan 2024 14:44:02 +0000
Message-ID: <283660.rc1468877237@nixpkgs.nixlore.dev>
In-Reply-To: <283660.patch.01e674ba9038@nixpkgs.nixlore.dev>
References: <283660@nixpkgs.nixlore.dev> <283660.patch.01e674ba9038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283660#discussion_r1468877237
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/transfer-sh.nix b/nixos/modules/services/misc/transfer-sh.nix
> @@ -0,0 +1,99 @@
> [...]
> +            ReadWritePaths = if localProvider then cfg.settings.BASEDIR else null;
> +            RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +            RestrictNamespaces = true;
> +            RestrictRealtime = true;
> +            StateDirectory = "transfer.sh";
> +            SystemCallArchitectures = [ "native" ];
> +            SystemCallFilter = [ "@system-service" ];
> +            WorkingDirectory = "/var/lib/transfer.sh";

The value for `WorkingDirectory` should not be hardcoded but set to `settings.BASEDIR`
