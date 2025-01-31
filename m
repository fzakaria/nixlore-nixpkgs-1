From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-nautilus: init at 0-unstable-2024-09-11
Date: Fri, 31 Jan 2025 14:58:18 +0000
Message-ID: <372211.rc1937447671@nixpkgs.nixlore.dev>
In-Reply-To: <372211.patch.fdf6cff147a6@nixpkgs.nixlore.dev>
References: <372211@nixpkgs.nixlore.dev> <372211.patch.fdf6cff147a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372211#discussion_r1937447671
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-nautilus/package.nix b/pkgs/by-name/co/code-nautilus/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "8ea0ce78f3f1f7a6af5f9e9cf93fc3e70015f61e";
> +    sha256 = "u10laS3BwUVCJYlQ6WivU7o/sFFv6cTeV+uxBEdD7oA=";
> +  };
> +
> +  buildInputs = [
> +    nautilus-python
> +    python3.pkgs.pygobject3
> +  ];

This is guaranteed to not work. You do need some invocation of `python3.withPackages`.
