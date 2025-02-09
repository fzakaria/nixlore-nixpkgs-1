From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wcslib: refactor and fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 16:47:05 +0000
Message-ID: <380492.rc1948147461@nixpkgs.nixlore.dev>
In-Reply-To: <380492.patch.914f4e549a2a@nixpkgs.nixlore.dev>
References: <380492@nixpkgs.nixlore.dev> <380492.patch.914f4e549a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380492#discussion_r1948147461
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcslib/package.nix b/pkgs/by-name/wc/wcslib/package.nix
> @@ -23,16 +23,19 @@ stdenv.mkDerivation rec {
>      "man"
>    ];
>  
> -  meta = with lib; {
> +  # DOCDIR and DOCLINK are set to the same path
> +  dontCheckForBrokenSymlinks = true;

The "aha, that's why" moment hasn't come to me, yet, when reading the comment. I'm more like :confused:

Edit: Which, according to my own comment in https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646337510, makes it perfectly fine to disable it.
