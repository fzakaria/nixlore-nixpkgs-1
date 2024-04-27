From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Sat, 27 Apr 2024 13:21:17 +0000
Message-ID: <301354.rc1581830068@nixpkgs.nixlore.dev>
In-Reply-To: <301354.rc1581199878@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.rc1581199878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581830068
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -969,7 +972,7 @@ in
>          sed serf sharutils sqlite subversion sysctl texinfo unzip which xz zstd
>  
>          # CF dependencies - don’t rebuild them.
> -        icu libiconv libxml2 zlib;
> +        icu libiconv libiconv-darwin libxml2 zlib;

I wasn’t think of that, but yeah. Nothing _should_, but there’s no way of stopping packages from doing it anyway. If they do, it should be the same package for both. (I wish there were a better way of handling aliases like this.)
