From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce.xfmpc: init at 0.3.1-2024-05-29
Date: Wed, 05 Jun 2024 10:31:41 +0000
Message-ID: <316510.rc1627465006@nixpkgs.nixlore.dev>
In-Reply-To: <316510.patch.616827fd9a24@nixpkgs.nixlore.dev>
References: <316510@nixpkgs.nixlore.dev> <316510.patch.616827fd9a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316510#discussion_r1627465006
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    libxfce4ui
> +    libmpd
> +  ];
> +  configureFlags = [
> +    # From some reason, upstream conditioned this maintainer mode with the
> +    # search of the vala compiler in `configure.ac`. Without `VALAC` set in the
> +    # makefiles, the build fails with a wierd and hard to understand error.
> +    "--enable-maintainer-mode"

`mkXfceDerivation` is always passing this:

https://github.com/NixOS/nixpkgs/blob/b57526ee5cf47504b759cda0b3655a73b40e9a61/pkgs/desktops/xfce/mkXfceDerivation.nix#L30

[Release tarball](https://archive.xfce.org/src/apps/xfmpc/) dists generated C files so I think neither the maintainer mode nor valac will be needed there. It looks like devs  [don't quite understand](https://matrix.to/#/!lhGQfSoqXljRjKiRMt:matrix.org/$7cHH2oMaUcMnkNYZ8Zc5cH8gwyR2_0OWxDQxBsysjTM?via=matrix.org&via=tarricone.org&via=tchncs.de) why we are not using release tarballs 🙃
