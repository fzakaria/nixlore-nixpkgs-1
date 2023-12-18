From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Mon, 18 Dec 2023 13:16:09 +0000
Message-ID: <275080.rc1430131577@nixpkgs.nixlore.dev>
In-Reply-To: <275080.patch.b27c3e8252a3@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.patch.b27c3e8252a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1430131577
X-GitHub-Login: markuskowa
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

Munge itself uses `Restart=on-abort` (https://github.com/dun/munge/blob/master/src/etc/munge.systemd.service.in)
