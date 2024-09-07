From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 11:21:08 +0000
Message-ID: <340125.rc1748053212@nixpkgs.nixlore.dev>
In-Reply-To: <340125.rc1748051667@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev> <340125.rc1748051667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#discussion_r1748053212
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -59,6 +63,9 @@ buildDotnetModule rec {
>    fixupPhase = ''
>      runHook preFixup
>  
> +    wrapProgram $out/bin/osu\! \

I would prefer to avoid escaping `!` since it makes harder to read, so yes, if you can replace every occurence it would be useful.
