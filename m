From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 20:24:05 +0000
Message-ID: <374647.rc1958745337@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.ba5ab8aa3d85@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.ba5ab8aa3d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958745337
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-gateway/package.nix b/pkgs/by-name/fi/firezone-gateway/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-5L8jhT4qoF6gkSW0TD+fe114Kl/BZvVaFA5UoqQWudc=";
> +  sourceRoot = "${src.name}/rust";
> +  buildAndTestSubdir = "gateway";
> +
> +  # Required to remove profiling arguments which conflict with this builder

Why? Building with framepointers is useful for many things not just profiling, including stack traces when things go wrong. Why can't nix not build with framepointers?
