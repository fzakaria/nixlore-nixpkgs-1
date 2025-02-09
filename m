From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wcslib: refactor and fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 14:23:50 +0000
Message-ID: <380492.rc1948118796@nixpkgs.nixlore.dev>
In-Reply-To: <380492.rc1948115999@nixpkgs.nixlore.dev>
References: <380492@nixpkgs.nixlore.dev> <380492.rc1948115999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380492#discussion_r1948118796
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wc/wcslib/package.nix b/pkgs/by-name/wc/wcslib/package.nix
> @@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
>      "man"
>    ];
>  
> +  postInstall = ''
> +    rm $out/share/doc/wcslib/wcslib

Issue raised in the original PR: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646326423
