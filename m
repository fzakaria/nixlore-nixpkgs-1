From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recordbox: init at 0.8.3
Date: Wed, 06 Nov 2024 14:39:23 +0000
Message-ID: <353909.rc1831133447@nixpkgs.nixlore.dev>
In-Reply-To: <353909.rc1831026208@nixpkgs.nixlore.dev>
References: <353909@nixpkgs.nixlore.dev> <353909.rc1831026208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353909#discussion_r1831133447
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recordbox/package.nix b/pkgs/by-name/re/recordbox/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +
> +    substituteInPlace data/meson.build \
> +      --replace-fail "['validate', appstream_file]" "['validate-relax', '--nonet', appstream_file]"
> +  '';
> +
> +  cargoDeps = rustPlatform.importCargoLock { lockFile = ./Cargo.lock; };

Oh I see that upstream has no lockfile at all. When I read `Patch in our Cargo.lock` I thought we are replacing upstream's Cargo.lock with our own.
