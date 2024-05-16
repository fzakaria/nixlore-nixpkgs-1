From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: add withSecure flag and programs.less.package
Date: Thu, 16 May 2024 11:31:40 +0000
Message-ID: <311928.rc1603176522@nixpkgs.nixlore.dev>
In-Reply-To: <311928.rc1601943710@nixpkgs.nixlore.dev>
References: <311928@nixpkgs.nixlore.dev> <311928.rc1601943710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311928#discussion_r1603176522
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -37,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Look for 'sysless' in /etc.
>      "--sysconfdir=/etc"
>      "--with-regex=pcre2"
> -  ];
> +  ] ++ lib.optional withSecure "--with-secure";

I tried this ("-secure" and "secure"), but "--without-secure" seems to compile with secure enabled. Bit confused what's going on there, but the original does work, so I'll leave this as-is.
