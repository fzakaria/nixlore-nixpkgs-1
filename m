From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Wed, 20 Dec 2023 10:51:40 +0000
Message-ID: <275080.rc1432561717@nixpkgs.nixlore.dev>
In-Reply-To: <275080.rc1430131577@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.rc1430131577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1432561717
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

In general I would also prefer to use the up-stream choice, unless there is a good reason not to. 
In this case, I have no strong opinion and we can leave it as-is right now.

Keep in mind though that any of these options would reload the service even if a misconfiguration would cause the abort/failure, causing a lot of noise in the logs. Thus the "Reload" option should only be used for system critical services, which munge is not IMHO.
