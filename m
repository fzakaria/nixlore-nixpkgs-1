From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: add hyper support
Date: Wed, 20 Nov 2024 13:04:28 +0000
Message-ID: <357552.rc1850282979@nixpkgs.nixlore.dev>
In-Reply-To: <357552.rc1850278864@nixpkgs.nixlore.dev>
References: <357552@nixpkgs.nixlore.dev> <357552.rc1850278864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357552#discussion_r1850282979
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhyper/package.nix b/pkgs/by-name/li/libhyper/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    hash = "sha256-neFCZfMWm+FV+VlSXpvrxaGj+wF+exVDZv3JG4wiX7o=";
> +  };
> +
> +  # Add a Cargo.lock
> +  #
> +  # Make sure rustc always emits cdylib artifacts
> +  postPatch = ''
> +    ln -sf ${./Cargo.lock} Cargo.lock

Hyper is usually used as a library, and ~~Cargo's commit guidelines generally advise against including a Cargo.lock for libraries~~ 

Apparently that's a [historical practice](https://blog.rust-lang.org/2023/08/29/committing-lockfiles.html): https://doc.rust-lang.org/cargo/faq.html#why-have-cargolock-in-version-control leaves the choice open while stating that Cargo.lock doesn't affect library consumers. I guess it's okay to ask them to add a Cargo.lock then
