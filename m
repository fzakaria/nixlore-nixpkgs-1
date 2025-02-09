From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wcslib: refactor and fix noBrokenSymlinks
Date: Sun, 09 Feb 2025 14:44:44 +0000
Message-ID: <380492.rc1948123450@nixpkgs.nixlore.dev>
In-Reply-To: <380492.rc1948115999@nixpkgs.nixlore.dev>
References: <380492@nixpkgs.nixlore.dev> <380492.rc1948115999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380492#discussion_r1948123450
X-GitHub-Login: wolfgangwalther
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

Fully agree. If you're not sure, it would probably be better to disable the check, instead of nuking the symlink.

But if you **are sure** why it's OK to remove it - a code comment should explain why that's the case.
