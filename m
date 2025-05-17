From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] degit-rs: init at 0.1.2-unstable-2021-09-22
Date: Sat, 17 May 2025 11:08:12 +0000
Message-ID: <407279.rc2094094424@nixpkgs.nixlore.dev>
In-Reply-To: <407279.rc2092653060@nixpkgs.nixlore.dev>
References: <407279@nixpkgs.nixlore.dev> <407279.rc2092653060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407279#discussion_r2094094424
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/degit-rs/package.nix b/pkgs/by-name/de/degit-rs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  # The source repo doesn't provide a Cargo.lock file, so we need to create one
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  cargoLock.lockFile = ./Cargo.lock;

I'm not sure how to explain the exact principle, but if I delete that line on my machine, the build fails with `cargo.lock` not found.
