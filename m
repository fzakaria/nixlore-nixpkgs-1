From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvi: Fix build by applying Debian patches and enabling wide chars
Date: Fri, 03 Oct 2025 17:09:11 +0000
Message-ID: <410629.rc2402689086@nixpkgs.nixlore.dev>
In-Reply-To: <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
References: <410629@nixpkgs.nixlore.dev> <410629.patch.f16fbc7b2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410629#discussion_r2402689086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
> @@ -2,48 +2,75 @@
> [...]
> +    # "--with-gnu-ld=yes"
> +    # XXX: TODO: Integrate with a sendmail facility for recover file notifications
> +    # "ac_cv_path_vi_cv_path_sendmail=sendmail"
> +    # XXX: TODO: This should auto-detect /var/tmp/vi.recover instead
> +    "vi_cv_path_preserve=/var/tmp"
> +    # Let autoconf select shell from stdenv
> +    # "vi_cv_path_shell=/bin/sh"
> +    # "vi_cv_revoke=no"

```suggestion
    "--enable-widechar"
    # XXX: TODO: Integrate with a sendmail facility for recover file notifications
    # "ac_cv_path_vi_cv_path_sendmail=sendmail"
    # XXX: TODO: This should auto-detect /var/tmp/vi.recover instead
    "vi_cv_path_preserve=/var/tmp"
```
