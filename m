From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: fix writeFile no longer taking null as an argument warning
Date: Thu, 08 Aug 2024 23:41:44 +0000
Message-ID: <331784.rc1710446564@nixpkgs.nixlore.dev>
In-Reply-To: <331784.patch.96790120dfd8@nixpkgs.nixlore.dev>
References: <331784@nixpkgs.nixlore.dev> <331784.patch.96790120dfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331784#discussion_r1710446564
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -866,7 +866,7 @@ let
>            { name = "limits"; enable = cfg.limits != []; control = "required"; modulePath = "${package}/lib/security/pam_limits.so"; settings = {
>              conf = "${makeLimitsConf cfg.limits}";
>            }; }
> -          { name = "motd"; enable = cfg.showMotd && (config.users.motd != null || config.users.motdFile != null); control = "optional"; modulePath = "${package}/lib/security/pam_motd.so"; settings = {
> +          { name = "motd"; enable = cfg.showMotd && (config.users.motd != "" || config.users.motdFile != null); control = "optional"; modulePath = "${package}/lib/security/pam_motd.so"; settings = {

Also update the assertion that checks `config.users.motd` on line 1501.
