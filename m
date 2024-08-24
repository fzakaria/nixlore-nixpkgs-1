From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scalene: 1.5.43.2 -> 1.5.44.1
Date: Sat, 24 Aug 2024 23:39:16 +0000
Message-ID: <337099.rc1730172834@nixpkgs.nixlore.dev>
In-Reply-To: <337099.patch.c6b45b1dadc9@nixpkgs.nixlore.dev>
References: <337099@nixpkgs.nixlore.dev> <337099.patch.c6b45b1dadc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337099#discussion_r1730172834
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -2,33 +2,65 @@
> [...]
>  
> +  printf-src = fetchFromGitHub {
> +    owner = "mpaland";
> +    repo = "printf";
> +    name = "printf";
> +    rev = "v4.0.0";
> +    sha256 = "sha256-tgLJNJw/dJGQMwCmfkWNBvHB76xZVyyfVVplq7aSJnI=";
> +  };

`heap-layers-src` and `printf-src` don't need to be parameters to `buildPythonPackage`. It would be preferable to put them in a `let ... in` block above `buildPythonPackage`.
