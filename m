From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Sat, 28 Oct 2023 08:04:23 +0000
Message-ID: <262915.rc1375204128@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1368648731@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1368648731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1375204128
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      certspotter = 327;

I think next to never. The cases I can come up with:
 - when you need the UID to match across machines,
 - when the UID needs to match a constant (e.g. in a package),
 - to deal with some weird edge cases of the uid selection system.

(Note that the `[ug]id-map` files contain [UG]IDs for groups that don't exist anymore, too, so if they get recreated under the same name they get the same UID back. I didn't know this when I was writing my previous comment.)
