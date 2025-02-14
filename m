From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containeryard: init at 0.3.12
Date: Fri, 14 Feb 2025 23:03:45 +0000
Message-ID: <371544.rc1956824730@nixpkgs.nixlore.dev>
In-Reply-To: <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
References: <371544@nixpkgs.nixlore.dev> <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371544#discussion_r1956824730
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';

Please add a comment stating that upstream does not ship a `Cargo.toml`.
Ideally, link to GitHub issue asking them to do so.
