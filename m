From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: fix darwin build
Date: Tue, 01 Jul 2025 10:12:16 +0000
Message-ID: <421260.rc2177109356@nixpkgs.nixlore.dev>
In-Reply-To: <421260.rc2176712398@nixpkgs.nixlore.dev>
References: <421260@nixpkgs.nixlore.dev> <421260.rc2176712398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421260#discussion_r2177109356
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -389,6 +389,10 @@ rec {
>          url = "https://bugs.debian.org/cgi-bin/bugreport.cgi?att=1;bug=1009196;filename=lua_fixed_hash.patch;msg=45";
>          sha256 = "sha256-FTu1eRd3AUU7IRs2/7e7uwHuvZsrzTBPypbcEZkU7y4=";
>        })
> +      # LuaJIT version number was already truncated by TexLive from

Added the explanation to `bin.nix` now. After going through all this reasoning, I now also decided to shift the digits by one again, it seems unlikely that TexLive will be updated twice within 11 days, and this way the version number is stable for 30 years.
