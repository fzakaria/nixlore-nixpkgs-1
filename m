From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 4.1.2 -> 4.2.0
Date: Tue, 01 Apr 2025 09:46:52 +0000
Message-ID: <394933.rc2022526016@nixpkgs.nixlore.dev>
In-Reply-To: <394933.rc2022191108@nixpkgs.nixlore.dev>
References: <394933@nixpkgs.nixlore.dev> <394933.rc2022191108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394933#discussion_r2022526016
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netatalk/0000-no-install-under-usr-cupsd.patch b/pkgs/by-name/ne/netatalk/0000-no-install-under-usr-cupsd.patch
> @@ -0,0 +1,29 @@
> [...]
> ++#    configure_file(
> ++#        input: 'pap.in',
> ++#        output: 'pap',
> ++#        configuration: cdata,
> ++#        install: true,
> ++#        install_dir: cups_libdir / 'cups/backend',
> ++#    )
> ++#endif

yep. Nix/NixOS is not FHS compliant. Everything is `/nix/store`-centric.
