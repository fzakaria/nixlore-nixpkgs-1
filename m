From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 16:32:59 +0000
Message-ID: <296718.rc1545731521@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545653642@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545653642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545731521
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,489 @@
> [...]
> +              UMask = 0027;
> +
> +              WorkingDirectory = fullDataDir cfg;
> +              ReadWritePaths = fullDataDir cfg;
> +              StateDirectory = cfg.dataDir;
> +              EnvironmentFile = cfg.environmentFile;
> +
> +              ExecStart = "${lib.getExe upperCfg.package} --config='${settingsFile cfg}'";

Don't worry about it. Basically if the user configures data dir or registration file with a `'` or something we will have a bad time. But this is basically true of every nixos module...
