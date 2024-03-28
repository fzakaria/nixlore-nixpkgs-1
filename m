From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gossip: init at 0.9
Date: Thu, 28 Mar 2024 12:05:46 +0000
Message-ID: <299712.rc1542814171@nixpkgs.nixlore.dev>
In-Reply-To: <299712.patch.3a66dcbea5e6@nixpkgs.nixlore.dev>
References: <299712@nixpkgs.nixlore.dev> <299712.patch.3a66dcbea5e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299712#discussion_r1542814171
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      "speedy-0.8.6" = "sha256-ltJQud1kEYkw7L2sZgPnD/teeXl2+FKgyX9kk2IC2Xg=";
> +    };
> +  };
> +
> +  # See https://github.com/mikedilger/gossip/blob/0.9/README.md.
> +
> +  # Compile binary optimized for exact processor with the newest features enabled.
> +  RUSTFLAGS = "-C target-cpu=native --cfg tokio_unstable";

Not sure this optimization should be made, I'd assume it could lead to issues when the package is built on a system with newer cpu features and then substituted to a system that hasn't got these optimizations? But I'm not a rust expert...
