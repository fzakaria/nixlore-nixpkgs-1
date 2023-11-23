From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/sudo-rs: cleanup
Date: Thu, 23 Nov 2023 16:25:23 +0000
Message-ID: <263471.rc1403580385@nixpkgs.nixlore.dev>
In-Reply-To: <263471.patch.bcc2d1238a1c@nixpkgs.nixlore.dev>
References: <263471@nixpkgs.nixlore.dev> <263471.patch.bcc2d1238a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263471#discussion_r1403580385
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -943,6 +943,11 @@ let
>        value.source = pkgs.writeText "${name}.pam" service.text;
>      };
>  
> +  sudoConfigForSSHAgentAuth = optionalString config.security.pam.enableSSHAgentAuth ''

add "optional" to variable name, since it's not immediatly clear it's an optionalString value.
