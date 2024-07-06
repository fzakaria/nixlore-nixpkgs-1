From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-memory-allocator: init at 3.1.0
Date: Sat, 06 Jul 2024 15:18:21 +0000
Message-ID: <325046.rc1667381315@nixpkgs.nixlore.dev>
In-Reply-To: <325046.rc1667376960@nixpkgs.nixlore.dev>
References: <325046@nixpkgs.nixlore.dev> <325046.rc1667376960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325046#discussion_r1667381315
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-memory-allocator/package.nix b/pkgs/by-name/vu/vulkan-memory-allocator/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-j0Z9OEwQx3RB2cni9eK3gYfwkhOc2ST213b6VseaVzg=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +

https://ryantm.github.io/nixpkgs/stdenv/stdenv/

> Dependencies can be broken down along three axes: their host and target platforms relative to the new derivation’s, and whether they are propagated. The platform distinctions are motivated by cross compilation; see [Cross-compilation](https://ryantm.github.io/nixpkgs/stdenv/cross-compilation/#chap-cross) for exactly what each platform means. [^footnote-stdenv-ignored-build-platform] But even if one is not cross compiling, the platforms imply whether or not the dependency is needed at run-time or build-time, a concept that makes perfect sense outside of cross compilation. By default, the run-time/build-time distinction is just a hint for mental clarity, but with strictDeps set it is mostly enforced even in the native case.
