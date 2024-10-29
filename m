From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Tue, 29 Oct 2024 11:32:47 +0000
Message-ID: <351158.rc1820625594@nixpkgs.nixlore.dev>
In-Reply-To: <351158.patch.17d3052d4884@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev> <351158.patch.17d3052d4884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#discussion_r1820625594
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -44,6 +44,52 @@ let
> [...]
> +        { fromMajor = 14; minor = [ "02" "04" "10" "11" "12" ]; }
> +        { fromMajor = 15; minor = [ "04" "05" "06" "07" "08" "09" ]; }
> +        { fromMajor = 16; minor = [ "03" "09" ]; }
> +        { fromMajor = 17; minor = [ "03" "09" "10" ]; }
> +        { fromMajor = 18; minor = [ "03" "09" ]; }
> +        { fromMajor = 21; minor = [ "03" "05" "11" ]; }
> +        { fromMajor = 22; minor = [ "05" "11" ]; }
> +      ];

This turned from a very sparse representation that made sense to me, to basically listing all versions from 2013 to 2018 exhaustively, and I'm less content with the patch for it. We could omit two lines if we ignore 17.10 (the 21min mistake), but then I'd have to add a comment explaining why, and it doesn't seem worth diverging from the "include everything" stance.

If anyone has a significantly more compact idea that doesn't need to be updated twice a year, I'm open for improvements.
