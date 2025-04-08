From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gnucash: Build from existing gnucash package
Date: Tue, 08 Apr 2025 15:58:09 +0000
Message-ID: <387100.rc2033525271@nixpkgs.nixlore.dev>
In-Reply-To: <387100.rc2031593744@nixpkgs.nixlore.dev>
References: <387100@nixpkgs.nixlore.dev> <387100.rc2031593744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387100#discussion_r2033525271
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
> @@ -94,6 +103,20 @@ stdenv.mkDerivation rec {
>      })
>    ];
> 
> +  postPatch = ''
> +    patch -p0 <<END_PATCH

Unsure if there are other good ways, I solved it [here](https://github.com/nevivurn/nixpkgs/blob/123ae57041b56b40685b7c752df51714f25fbf38/pkgs/servers/web-apps/kavita/default.nix#L44-L49) by creating the patch with [`@vars@`](https://github.com/nevivurn/nixpkgs/blob/123ae57041b56b40685b7c752df51714f25fbf38/pkgs/servers/web-apps/kavita/change-webroot.diff#L23) and and substituting them again in postPatch.
