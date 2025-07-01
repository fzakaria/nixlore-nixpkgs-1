From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: fix darwin build
Date: Tue, 01 Jul 2025 09:26:43 +0000
Message-ID: <421260.rc2176991169@nixpkgs.nixlore.dev>
In-Reply-To: <421260.rc2176712398@nixpkgs.nixlore.dev>
References: <421260@nixpkgs.nixlore.dev> <421260.rc2176712398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421260#discussion_r2176991169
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

The `367` stems from https://github.com/NixOS/nixpkgs/issues/388423#issuecomment-2709793267. Originally I simply copied it from there, but here is my understanding after digging into this a bit more:
- The original patch version number of LuaJIT is a unit timestamp of the git commit (see [this comment in the main package](https://github.com/NixOS/nixpkgs/blob/3016b4b15d13f3089db8a41ef937b13a9e33a8df/pkgs/development/interpreters/luajit/2.1.nix#L9))
- Truncating to the last 5 digits as done in TexLive is non-monotonic, because it rolls over every 1.1 days
- We need a version number <= 1023, so going for the first digits would give us only `173`, which would only change every 115 days
- By going for digits `3-5` (counting from the left), we end up with a number that changes every 1.1 days and only rolls over (becomes non-monotonic) after 3.2 years

I guess it might make sense to add this explanation in the comments as well, so whoever is jumping through these hoops next time has it easier.
