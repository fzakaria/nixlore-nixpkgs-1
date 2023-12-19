From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Tue, 19 Dec 2023 13:00:49 +0000
Message-ID: <275080.rc1431374542@nixpkgs.nixlore.dev>
In-Reply-To: <275080.rc1430131577@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.rc1430131577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1431374542
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
> @@ -45,19 +45,25 @@ in
> [...]
> -        PIDFile = "/run/munge/munged.pid";
> -        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = "${pkgs.munge}/bin/munged --foreground --key-file ${cfg.password}";
>          User = "munge";
>          Group = "munge";
>          StateDirectory = "munge";
>          StateDirectoryMode = "0711";
> +        Restart = "on-failure";

If in doubt, I'd prefer to use the upstream choice. It may be a matter of personal taste, but I don't like automatic restarts that hide software quality problems.
