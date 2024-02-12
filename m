From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 09:57:49 +0000
Message-ID: <288134.rc1485950614@nixpkgs.nixlore.dev>
In-Reply-To: <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1485950614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ e2fsprogs ];
> +
> +  patches = [
> +    ./ext3grep-build.patch
> +    ./ext3grep-e2fsprogs-1.44.1.patch
> +  ];

these patches look like they might be from the debian distribution?
use fetchpatch to pull them, should be able to access them from
https://salsa.debian.org/pkg-security-team/ext3grep/-/tree/debian/master/debian/patches?ref_type=heads
and can grep nixpkgs for `salsa.debian.org` for some examples.
