From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Tue, 07 Nov 2023 18:34:40 +0000
Message-ID: <262790.rc1385387289@nixpkgs.nixlore.dev>
In-Reply-To: <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev> <262790.patch.b9423822168b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#discussion_r1385387289
X-GitHub-Login: delroth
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

IMO that's the wrong way around - if we make this optional, then modules/security/pam.nix should insert this config via security.sudo.extraConfig, instead of making the sudo module change its behavior based on options defined in other modules.
