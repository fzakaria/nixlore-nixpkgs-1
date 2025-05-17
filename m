From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Google Authenticator 2FA support over XRDP
Date: Sat, 17 May 2025 20:11:08 +0000
Message-ID: <407736.rc2094200796@nixpkgs.nixlore.dev>
In-Reply-To: <407736.patch.833118797651@nixpkgs.nixlore.dev>
References: <407736@nixpkgs.nixlore.dev> <407736.patch.833118797651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407736#discussion_r2094200796
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -634,6 +634,15 @@ let
> [...]
> +        forwardPass = lib.mkOption {
> +          type = lib.types.bool;
> +          default = false;
> +          description = ''
> +            The entered password is put on the stack for other
> +            PAM modules to use.
> +          '';
> +        };

This option should be specific to Google Authenticator, under the `security.pam.services.<name>.googleAuthenticator` option. The reason is that forwarding the password is not a generally applicable option; it is specific to different PAM rules, and users may wish to mix-and-match the settings.

As a bonus, if you do that, you can make the description more specific to Google Authenticator so that it's easier for users to understand what it does and why they should enable this option.
