From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: allow logging in via fingerprint
Date: Tue, 02 Jul 2024 14:46:41 +0000
Message-ID: <321591.rc1662678043@nixpkgs.nixlore.dev>
In-Reply-To: <321591.patch.9d41fe6fcc4d@nixpkgs.nixlore.dev>
References: <321591@nixpkgs.nixlore.dev> <321591.patch.9d41fe6fcc4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321591#discussion_r1662678043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -321,6 +321,22 @@ in
> [...]
> +      gdm-fingerprint.text = mkIf config.services.fprintd.enable ''
> +        auth       required                    pam_shells.so
> +        auth       requisite                   pam_nologin.so
> +        auth       requisite                   pam_faillock.so      preauth
> +        auth       required                    ${pkgs.fprintd}/lib/security/pam_fprintd.so
> +        auth       optional                    pam_permit.so
> +        auth       required                    pam_env.so
> +        auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so

I am seeing the following in the journal:

```
gdm-fingerprint][1033624]: PAM bad jump in stack
```

Probably caused by the `default=1`, which should skip one `auth` instruction when `pam_gdm` gives anything but success, there are no further `auth`instructions.
