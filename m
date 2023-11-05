From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] heroic: 2.9.2 -> 2.10.0
Date: Sun, 05 Nov 2023 13:13:05 +0000
Message-ID: <265555.rc1382573642@nixpkgs.nixlore.dev>
In-Reply-To: <265555.patch.2513ca1dbc31@nixpkgs.nixlore.dev>
References: <265555@nixpkgs.nixlore.dev> <265555.patch.2513ca1dbc31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265555#discussion_r1382573642
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -29,7 +29,10 @@ buildFHSEnv {
>      perl
>      psmisc
>      python3
> +    unzip
>      which
> +    wine

I don't agree with adding Wine in the FHS env:
- That Wine specifically is stable Wine, which isn't really recommended for games (for instance, all Unity games suffer from this bug: https://bugs.winehq.org/show_bug.cgi?id=48121)
- If someone already has a version of Wine installed system-wide, they'll have to forcefully install another version that they may not want to use
- Heroic allows you to install whatever Wine version you want, what's the point in including one here?

Also, it was removed from Lutris #224545 and Bottles #202265.
