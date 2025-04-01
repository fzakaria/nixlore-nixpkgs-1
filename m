From: "rdmark" <rdmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 4.1.2 -> 4.2.0
Date: Tue, 01 Apr 2025 05:57:30 +0000
Message-ID: <394933.rc2022191108@nixpkgs.nixlore.dev>
In-Reply-To: <394933.patch.5ecb2f292979@nixpkgs.nixlore.dev>
References: <394933@nixpkgs.nixlore.dev> <394933.patch.5ecb2f292979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394933#discussion_r2022191108
X-GitHub-Login: rdmark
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

Is the standard CUPS libdir not writable on Nix? Or is Nix storing CUPS backends in a different dir?
