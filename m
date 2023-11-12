From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Sun, 12 Nov 2023 20:13:37 +0000
Message-ID: <266324.rc1390474511@nixpkgs.nixlore.dev>
In-Reply-To: <266324.patch.c772d9c64563@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev> <266324.patch.c772d9c64563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#discussion_r1390474511
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bk/package.nix b/pkgs/by-name/bk/bk/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-pE5loMwNMdHL3GODiw3kVVHj374hf3+vIDEYTqvx5WI=";
> +
> +  nativeBuildInputs = [ go-md2man installShellFiles pkg-config ];
> +
> +  postBuild = ''
> +    sed -i '$ a # Source and further info' README.md

Any particular you don't just use `cat` or `echo`? I mean, sure it works with `sed`, it's just an unusual way of doing it.
