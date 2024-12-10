From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syspower: init at 0-unstable-2024-12-12
Date: Tue, 10 Dec 2024 02:36:25 +0000
Message-ID: <363716.rc1877145250@nixpkgs.nixlore.dev>
In-Reply-To: <363716.rc1876911690@nixpkgs.nixlore.dev>
References: <363716@nixpkgs.nixlore.dev> <363716.rc1876911690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363716#discussion_r1877145250
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syspower/package.nix b/pkgs/by-name/sy/syspower/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    gtk4-layer-shell
> +  ];
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ];
> +

Removing the `wrapProgram` step from `installPhase` and adding the `env.NIX_LDFLAGS` line makes the program fail to start. Just to confirm, this is adding an attribute to the `stdenv.mkDerivation` call?
