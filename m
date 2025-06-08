From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Sun, 08 Jun 2025 22:57:22 +0000
Message-ID: <414584.rc2134848991@nixpkgs.nixlore.dev>
In-Reply-To: <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev> <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#discussion_r2134848991
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    src = "${quintSrc}/quint";
> +    npmDepsHash = "sha256-FYNSr5B0/oJ4PbU/HUVqSdPG8kFvq4vRFnYwwdMf+jQ=";
> +    npmBuildScript = "compile";
> +
> +    dontNpmPrune = true;
> +    installPhase = ''
> +      mkdir -p $out/share/quint
> +      cp -r node_modules $out/share/quint/

We do, otherwise the dependencies can't be found. Those can be moves (`mv`) instead of copies though, I'll make that change.
