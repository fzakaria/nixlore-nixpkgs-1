From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Sun, 30 Jun 2024 02:45:53 +0000
Message-ID: <310466.rc1660056864@nixpkgs.nixlore.dev>
In-Reply-To: <310466.rc1655584359@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev> <310466.rc1655584359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#discussion_r1660056864
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1006,6 +1026,7 @@ mapAliases ({
>    openimageio2 = openimageio; # Added 2023-01-05
>    openimageio_1 = throw "'openimageio_1' has been removed, please update to 'openimageio' 2"; # Added 2023-06-14
>    openisns = open-isns; # Added 2020-01-28
> +  openjfx15 = javaPackages.openjfx15; # Added 2024-05-09

Oh I remember why. Aliases aren't allowed to be used within Nixpkgs. I put it in aliases since the goal was to deprecate jfx 15 and openjdk 16 within Nixpkgs, but continue to export it for the sake of backwards compatibility. What I don't understand is why openjdk16 wasn't in all-packages.nix previously, while openjfx15 was.
