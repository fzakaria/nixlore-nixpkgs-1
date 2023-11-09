From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Thu, 09 Nov 2023 15:24:20 +0000
Message-ID: <262790.rc1388167216@nixpkgs.nixlore.dev>
In-Reply-To: <262790.rc1387269981@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.rc1387269981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1388167216
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -207,10 +209,8 @@ in
>        ''
>          # Don't edit this file. Set the NixOS options ‘security.sudo.configFile’
>          # or ‘security.sudo.extraRules’ instead.
> -
> -        # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
> -        Defaults env_keep+=SSH_AUTH_SOCK
> -
> +      ''

It is deliberate: the multi-line string ends there, and the next one in the list is produced by `(pipe cfg.extraRules ...)`
