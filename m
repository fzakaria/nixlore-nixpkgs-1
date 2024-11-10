From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: unpin from gcc-9
Date: Sun, 10 Nov 2024 06:38:06 +0000
Message-ID: <351467.rc1835599591@nixpkgs.nixlore.dev>
In-Reply-To: <351467.patch.c3d9cee7d8f9@nixpkgs.nixlore.dev>
References: <351467@nixpkgs.nixlore.dev> <351467.patch.c3d9cee7d8f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351467#discussion_r1835599591
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umoria/package.nix b/pkgs/by-name/um/umoria/package.nix
> @@ -21,6 +22,38 @@ gcc9Stdenv.mkDerivation rec {
> [...]
> +      name = "clang-crash.patch";
> +      url = "https://github.com/dungeons-of-moria/umoria/commit/d073e8f867c49bb04a02c1995dd3efb0c5cc07e7.patch";
> +      hash = "sha256-4uwO8fe4M5jt0IM0z6MjO8UaEezweMA5L+pusel4VUU=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # Do not apply blanter -Werror as it tends to fail on fresher

What's "blanter"? Is it a typo of "blanket"? :)
