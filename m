From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 11:16:49 +0000
Message-ID: <340125.rc1748052132@nixpkgs.nixlore.dev>
In-Reply-To: <340125.rc1748051667@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev> <340125.rc1748051667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#discussion_r1748052132
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
> @@ -59,6 +63,9 @@ buildDotnetModule rec {
>    fixupPhase = ''
>      runHook preFixup
>  
> +    wrapProgram $out/bin/osu\! \

Yep, that works too. Do you think we should use this everywhere? There are a lot of `\!`s.
Edit: `wrapProgram $out/bin/osu!` also works
