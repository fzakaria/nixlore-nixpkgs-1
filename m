From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lz4: use CMake to build
Date: Sun, 09 Jun 2024 13:07:43 +0000
Message-ID: <318512.rc1632291192@nixpkgs.nixlore.dev>
In-Reply-To: <318512.patch.216e8c8ce764@nixpkgs.nixlore.dev>
References: <318512@nixpkgs.nixlore.dev> <318512.patch.216e8c8ce764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318512#discussion_r1632291192
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -1,19 +1,29 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = lib.optional finalAttrs.doCheck valgrind;
> +
> +  # TODO(@Ericson2314): Separate binaries and libraries
> +  outputs = [ "bin" "out" "dev" ];

nitpick
```suggestion
  outputs = [ "bin" "out" "dev" "man" ];
```
