From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerogramme: init at 0.3.0
Date: Tue, 06 Aug 2024 13:44:28 +0000
Message-ID: <332674.rc1705568614@nixpkgs.nixlore.dev>
In-Reply-To: <332674.patch.086889c30ac0@nixpkgs.nixlore.dev>
References: <332674@nixpkgs.nixlore.dev> <332674.patch.086889c30ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332674#discussion_r1705568614
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerogramme/package.nix b/pkgs/by-name/ae/aerogramme/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "imap-codec-2.0.0" = "sha256-o64Q74Q84xLRfU4K4JtcjyS0J8mfoApvUs9siscd0RA=";
> +      "imap-flow-0.1.0" = "sha256-IopxybuVt5OW6vFiw/4MxojzaNZrKu2xyfaX6F8IYlA=";
> +      "k2v-client-0.0.4" = "sha256-V71FCIsgK3VStFOzVntm8P0vXRobF5rQ74qar+cKyik=";
> +      "smtp-message-0.1.0" = "sha256-FoSakm3D1xg1vefLf/zkyvzsij1G0QstK3CRo+LbByE=";
> +    };
> +  };

Are you sure that a separate Cargo.lock is required? Did `cargoHash` from [their lockfile](https://git.deuxfleurs.fr/Deuxfleurs/aerogramme/src/branch/main/Cargo.lock) not work?

I ask because there is an [ongoing effort](https://github.com/NixOS/nixpkgs/issues/327063) to reduce the amount of Cargo.lock files in Nixpkgs.
