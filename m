From: "real-or-random" <real-or-random@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Sat, 17 Jan 2026 14:53:22 +0000
Message-ID: <286587.rc2701201534@nixpkgs.nixlore.dev>
In-Reply-To: <286587.rc2020685993@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.rc2020685993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r2701201534
X-GitHub-Login: real-or-random
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -335,8 +358,10 @@ in
>          auth       requisite                   pam_faillock.so      preauth
>          auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
>          auth       required                    pam_env.so
> +        ${lib.optionalString config.boot.initrd.systemd.enable ''
> +          auth       optional ${config.systemd.package}/lib/security/pam_systemd_loadkey.so${loadkeyArgs}

@guttermonk: Unfortunately this can't possibly work on greetd because greetd skips the `auth` phase entirely when doing autologin. The author of greetd has a separate PAM module for getting the LUKS password. See https://lists.sr.ht/~kennylevinsen/greetd-devel/%3CCAOVAYzup8rEVtq1q4Bw5jZS=tf1WyeWwhHB0jgHvoZyhUuGZeg@mail.gmail.com%3E for more background.

(Would be great if you can mention this piece of information also on the nixos discourse. I didn't want to create an account just to post this information, so I'm leaving it just here.)
