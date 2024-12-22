From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] n8n: package improvements
Date: Sun, 22 Dec 2024 18:01:44 +0000
Message-ID: <364947.rc1895011210@nixpkgs.nixlore.dev>
In-Reply-To: <364947.patch.d2b3fd14719d@nixpkgs.nixlore.dev>
References: <364947@nixpkgs.nixlore.dev> <364947.patch.d2b3fd14719d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364947#discussion_r1895011210
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
>      python3 # required to build sqlite3 bindings
>      node-gyp # required to build sqlite3 bindings
>      makeWrapper
> -  ] ++ lib.optional stdenv.hostPlatform.isDarwin [ xcbuild ];
> +  ] ++ lib.optional stdenv.isDarwin [ xcbuild ];

Please don't revert #341407 - we are using `hostPlatform.isDarwin` on purpose!
