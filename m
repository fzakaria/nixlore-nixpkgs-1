From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viskores: init at 1.0.0
Date: Fri, 04 Jul 2025 04:11:23 +0000
Message-ID: <422203.rc2184288909@nixpkgs.nixlore.dev>
In-Reply-To: <422203.rc2184279403@nixpkgs.nixlore.dev>
References: <422203@nixpkgs.nixlore.dev> <422203.rc2184279403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422203#discussion_r2184288909
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viskores/package.nix b/pkgs/by-name/vi/viskores/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "viskores";
> +    repo = "viskores";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jKuDM/NPfbMIfNpDNsDpmXdKuVobsr3s9+iht1zBLvI=";
> +  };
> +

strictDeps = true will broke find_package(MPI) in cmake project
cmake find mpi implemention via check mpiexec/mpicc in the path.
However mpi is essentialy an buildInput, we do need the binary mpiexec/mpicc in the path.
