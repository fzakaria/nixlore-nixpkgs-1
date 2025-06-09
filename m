From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Mon, 09 Jun 2025 00:32:39 +0000
Message-ID: <414584.rc2134871262@nixpkgs.nixlore.dev>
In-Reply-To: <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev> <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#discussion_r2134871262
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    owner = "informalsystems";
> +    repo = "quint";
> +    tag = "v${quintVersion}";
> +    hash = "sha256-CYQesIoDlIGCKXIJ/hpZqOZBVd19Or5VEKVERchJz68=";
> +  };
> +
> +  # Build the Quint CLI from source
> +  quintCLI = buildNpmPackage {

It can, partially. Certain commands (like `quint run --backend=rust` and `quint verify`) will download dependencies for you automatically, which can break nix things. So, for nix, the only way to install this should be with the full package here, in my understanding of things.
