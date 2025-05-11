From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 11 May 2025 13:00:19 +0000
Message-ID: <404158.rc2083518515@nixpkgs.nixlore.dev>
In-Reply-To: <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2083518515
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  version = "0.10.0";
> +  src = fetchFromGitHub {
> +    owner = "MDeLuise";
> +    repo = "plant-it";
> +    tag = version;
> +    hash = "sha256-QnujZecUu7bzllSsrLH6hSZMaWeOUXBrSZ5rbT56pDM=";
> +  };
> +  backend-src = "${src}/backend";

Put `src` in the main derivation and use [`sourceRoot`](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-sourceRoot) to change the directory. This will also let you drop it from `passthru` and do the same `sourceRoot` trick on the frontend.
