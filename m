From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: replace deprecated lastlog with lastlog2
Date: Sat, 20 Jan 2024 13:42:14 +0000
Message-ID: <282337.rc1460447288@nixpkgs.nixlore.dev>
In-Reply-To: <282337.patch.dfd3931018cf@nixpkgs.nixlore.dev>
References: <282337@nixpkgs.nixlore.dev> <282337.patch.dfd3931018cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282337#discussion_r1460447288
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1520,6 +1520,10 @@ in
>  
>      environment.etc = mapAttrs' makePAMService config.security.pam.services;
>  
> +    systemd.packages = optionals config.security.pam.services.login.updateWtmp [ pkgs.pam_lastlog2 ];
> +    systemd.services.lastlog2-import.enable = config.security.pam.services.login.updateWtmp;
> +    systemd.tmpfiles.packages = optionals config.security.pam.services.login.updateWtmp [ pkgs.pam_lastlog2 ];

While this "works" since this is the only in nix use of `updateWtmp` (which should probably be updated to be `updateLastlog`, but I didn't go searching for historical reasons), I feel like it should be relying on globbing `config.security.pam.services.*.updateWtmp` - but I'm not sure how to make this happen.
