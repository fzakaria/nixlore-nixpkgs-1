From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext4fuse: init at 0.1.3
Date: Sat, 27 Jul 2024 18:32:56 +0000
Message-ID: <330431.rc1694001505@nixpkgs.nixlore.dev>
In-Reply-To: <330431.patch.9f1c9a3ca4bb@nixpkgs.nixlore.dev>
References: <330431@nixpkgs.nixlore.dev> <330431.patch.9f1c9a3ca4bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330431#discussion_r1694001505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext4fuse/package.nix b/pkgs/by-name/ex/ext4fuse/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gerard";
> +    repo = "ext4fuse";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-bsFo+aaeNceSme9WBUVg4zpE4DzlmLHv+esQIAlTGGU=";
> +  };
> +
> +  nativeBuildInputs = [ fuseLib pkg-config which ];

fuseLib should go to buildInputs. Also we can inline the if.
