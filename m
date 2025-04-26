From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mono: 6.12.0.182 -> 6.14.1
Date: Sat, 26 Apr 2025 16:06:48 +0000
Message-ID: <401409.rc2061418352@nixpkgs.nixlore.dev>
In-Reply-To: <401409.patch.b0319a96fbb1@nixpkgs.nixlore.dev>
References: <401409@nixpkgs.nixlore.dev> <401409.patch.b0319a96fbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401409#discussion_r2061418352
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mono/6.nix b/pkgs/development/compilers/mono/6.nix
> @@ -1,13 +1,22 @@
> [...]
> +  extraPatches = [
> +    # https://gitlab.winehq.org/mono/mono/-/merge_requests/101
> +    # fixes a pointer cast on aarch64 that causes crashes
> +    (fetchpatch {
> +      url = "https://gitlab.winehq.org/mono/mono/-/commit/2224c6915a98f870cc9a3a9f9e3698e7b20e3d27.patch";
> +      hash = "sha256-qyc3t1OyDzWBSnNW+W2YpdgFfTBs1Ew13jwdGKs09u0=";
> +    })
> +  ];

The patches look fine, weird that they are not included in 6.14
