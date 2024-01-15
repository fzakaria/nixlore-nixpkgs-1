From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: re-enable `pam_lastlog` module
Date: Mon, 15 Jan 2024 17:57:29 +0000
Message-ID: <281182.c1892590117@nixpkgs.nixlore.dev>
In-Reply-To: <281182@nixpkgs.nixlore.dev>
References: <281182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281182#issuecomment-1892590117
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall we do
> 
> ```diff
> --- a/nixos/modules/security/pam.nix
> +++ b/nixos/modules/security/pam.nix
> @@ -813,9 +813,6 @@ let
>              skel = config.security.pam.makeHomeDir.skelDirectory;
>              inherit (config.security.pam.makeHomeDir) umask;
>            }; }
> -          { name = "lastlog"; enable = cfg.updateWtmp; control = "required"; modulePath = "${pkgs.pam}/lib/security/pam_lastlog.so"; settings = {
> -            silent = true;
> -          }; }
>            { name = "ecryptfs"; enable = config.security.pam.enableEcryptfs; control = "optional"; modulePath = "${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so"; }
>            # Work around https://github.com/systemd/systemd/issues/8598
>            # Skips the pam_fscrypt module for systemd-user sessions which do not have a password
> ```

I suggest doing it separately in `master`. It's a functional change. And we might as well try https://github.com/thkukuk/lastlog2 as a replacement.
