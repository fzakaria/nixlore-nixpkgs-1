From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geteduroam: init at 0.10
Date: Mon, 19 May 2025 11:04:57 +0000
Message-ID: <408187.rc2095456966@nixpkgs.nixlore.dev>
In-Reply-To: <408187.rc2094350642@nixpkgs.nixlore.dev>
References: <408187@nixpkgs.nixlore.dev> <408187.rc2094350642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408187#discussion_r2095456966
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "geteduroam";
> +    repo = "linux-app";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Mtzt6i8vJ5M8T0vrAOxXhawlhCmCMEnDQz0Jo6uV88A=";
> +  };
> +
> +  vendorHash = "sha256-b06wnqT88J7etNTFJ6nE9Uo0gOQOGvvs0vPNnJr6r4Q=";

> We can set something like `withGui? true` and put `geteduroam-cli = geteduroam.override { withGui = false; }` in `all-packages.nix`

adding new packages to `all-packages.nix` without an entry in by-name is disallowed by CI, and I don't plan on circumventing any CI checks. I vent about the current `.override` complications due to `by-name` in https://github.com/NixOS/nixpkgs/issues/404946
