From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retrospy: fix icon resolution
Date: Mon, 13 May 2024 09:03:25 +0000
Message-ID: <311127.rc1598125378@nixpkgs.nixlore.dev>
In-Reply-To: <311127.patch.5bb1386bb541@nixpkgs.nixlore.dev>
References: <311127@nixpkgs.nixlore.dev> <311127.patch.5bb1386bb541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311127#discussion_r1598125378
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retrospy/package.nix b/pkgs/by-name/re/retrospy/package.nix
> @@ -57,18 +65,13 @@ buildDotnetModule {
>  
>    inherit executables;
>  
> -  postInstall = ''
> -    mkdir -p $out/share/retrospy
> -    ${builtins.concatStringsSep "\n" (map (e: "cp ./${e}.ico $out/share/retrospy/${e}.ico") executables)}
> -  '';

Use something like convert from imagemagick to convert to png and install at `$out/share/icons/hicolor/"$size"x"$size"/apps/$e.png`
