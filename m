From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Wed, 08 Nov 2023 14:43:23 +0000
Message-ID: <262790.rc1386732512@nixpkgs.nixlore.dev>
In-Reply-To: <262790.rc1385387289@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.rc1385387289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1386732512
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -207,10 +209,12 @@ in
>        ''
>          # Don't edit this file. Set the NixOS options ‘security.sudo.configFile’
>          # or ‘security.sudo.extraRules’ instead.
> -
> +      ''
> +      (optionalString enableSSHAgentAuth ''

Good point, I didn't consider moving it entirely in `pam.nix` but that seems strictly better.
I'll write & test an extra commit for that this evening.
