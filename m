From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rumps: init at unstable-2025-02-02
Date: Mon, 03 Feb 2025 16:36:56 +0000
Message-ID: <378992.rc1939697682@nixpkgs.nixlore.dev>
In-Reply-To: <378992.patch.a24313946ddb@nixpkgs.nixlore.dev>
References: <378992@nixpkgs.nixlore.dev> <378992.patch.a24313946ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378992#discussion_r1939697682
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix b/pkgs/development/python-modules/pyobjc-framework-Cocoa/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # Put sw_vers in PATH
> +  preBuild = ''
> +    export PATH="${darwin.DarwinTools}/bin:$PATH"
> +  '';
> +
> +  # See https://github.com/ronaldoussoren/pyobjc/pull/641. Unfortunately, we
> +  # cannot just pull that diff with fetchpatch due to https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727.
> +  preConfigure = ''

Why are we not using postPatch here? That file exists in the source tarball https://github.com/ronaldoussoren/pyobjc/blob/master/pyobjc-framework-Cocoa/pyobjc_setup.py
