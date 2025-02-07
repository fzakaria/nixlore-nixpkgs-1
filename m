From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/bird: rename bird2 to bird, switch to bird3 by default
Date: Fri, 07 Feb 2025 14:20:09 +0000
Message-ID: <366190.rc1946601478@nixpkgs.nixlore.dev>
In-Reply-To: <366190.rc1946512947@nixpkgs.nixlore.dev>
References: <366190@nixpkgs.nixlore.dev> <366190.rc1946512947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366190#discussion_r1946601478
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -152,7 +152,7 @@ mapAliases {
>    bibata-extra-cursors = throw "bibata-cursors has been removed as it was broken"; # Added 2024-07-15
>    bitcoin-unlimited = throw "bitcoin-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
>    bitcoind-unlimited = throw "bitcoind-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
> -  bird = bird2; # Added 2025-01-11
> +  bird = bird3; # Added 2025-01-11

I don't aggree with this last minute change.

IMHO a general "bird" alias should point to the latest release. Not to some random old version where we're going to have to figure out what to do once we drop that version.

Yes, someone might be using `pkgs.bird` in some context and find themself with bird3, but i don't think that would be too bad. IMHO chances are good it just works.
Using `pkgs.bird2` was already an option previously, even if not well documented.

And with the other changes already happening i really would like to upgrade the "bird" refrence now and not down the line once we drop bird2.

Changing/Appending/Adding to the Release Notes might be something worth disccussing to make it more clear that the change is coming but it's even to some degree already included:

> services.bird2 has been renamed to services.bird and **the default bird package has been switched to bird3**. bird2 can still be choosen via the services.bird.package option.

Another option would of course be to just drop the `bird` alias once bird2 is removed. But i think there should be an versionless alias to the latest version like i think it's the cases with other software?
