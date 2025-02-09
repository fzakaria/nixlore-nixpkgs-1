From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: don't install examples due to broken symlinks
Date: Sun, 09 Feb 2025 12:03:03 +0000
Message-ID: <379889.rc1948075265@nixpkgs.nixlore.dev>
In-Reply-To: <379889.rc1947291403@nixpkgs.nixlore.dev>
References: <379889@nixpkgs.nixlore.dev> <379889.rc1947291403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379889#discussion_r1948075265
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
> @@ -42,6 +42,11 @@ stdenv.mkDerivation rec {
>      ./dont-call-setgroups-unconditionally.patch
>    ];
>  
> +  postPatch = ''
> +    # contains brocken symlinks
> +    rm examples/etc/*.pem

Unfortunately just removing the examples directory doesn't work. I've pushed another fix that disabled installing the examples via a configure flag.
