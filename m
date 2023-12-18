From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Mon, 18 Dec 2023 15:24:45 +0000
Message-ID: <275080.rc1430302570@nixpkgs.nixlore.dev>
In-Reply-To: <275080.rc1430131577@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.rc1430131577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1430302570
X-GitHub-Login: SomeoneSerge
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

Yes, and I used the same in the previous version of the PR. I grepped for `Restart =` in nixpkgs to see what do people normally use. I had also skimmed through `man systemd.service` and I couldn't see reasons to use `on-abort` (restart on non-zero exit status) over `on-failure`:

> If set to on-failure, the service will be restarted when the process exits with a non-zero exit code, is terminated by a signal (including on core dump, but excluding the aforementioned four signals), when an operation (such as service reload) times out, and when the configured watchdog timeout is triggered

I wasn't sure if it's worth opening an issue upstream
