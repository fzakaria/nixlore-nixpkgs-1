From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: allow logging in via fingerprint
Date: Tue, 02 Jul 2024 14:48:27 +0000
Message-ID: <321591.rc1662681673@nixpkgs.nixlore.dev>
In-Reply-To: <321591.patch.9d41fe6fcc4d@nixpkgs.nixlore.dev>
References: <321591@nixpkgs.nixlore.dev> <321591.patch.9d41fe6fcc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321591#discussion_r1662681673
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -321,6 +321,22 @@ in
> [...]
>  
> +      login.fprintAuth = mkIf config.services.fprintd.enable false;
> +      gdm-fingerprint.text = mkIf config.services.fprintd.enable ''
> +        auth       required                    pam_shells.so
> +        auth       requisite                   pam_nologin.so
> +        auth       requisite                   pam_faillock.so      preauth
> +        auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
> +        auth       optional                    pam_permit.so

I started looking into pam two weeks ago and according to my current understanding, this line does not do anything.
