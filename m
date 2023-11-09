From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Thu, 09 Nov 2023 15:26:23 +0000
Message-ID: <262790.rc1388170212@nixpkgs.nixlore.dev>
In-Reply-To: <262790.rc1387269981@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.rc1387269981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1388170212
X-GitHub-Login: delroth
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

Ah, I looked at it only in the context of 19e1420e138b5a89f00eb3d7adbdf99f97ad4d57 which doesn't have that `pipe.cfgExtraRules`, it's just two multiline strings in a row. It's a cosmetic thing in an intermediate commit, I don't care too much :)
