From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 13:34:15 +0000
Message-ID: <378966.rc1952657677@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1951861996@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1951861996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1952657677
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,190 @@
> [...]
> +        { pkgs, ... }:
> +        {
> +          services.matrix-alertmanager = {
> +            enable = true;
> +            tokenFile = pkgs.writeText "token.txt" "faketoken";
> +            secretFile = pkgs.writeText "secret.txt" "wontbeused";
> +            homeserverUrl = "http://homeserver:8448";
> +            matrixRooms = "matrix/!123:localhost:8448";

Added a comment for this. This is a [Room ID in matrix terminology since it starts with a `!`](https://spec.matrix.org/v1.13/#room-structure). Matrix-alertmanager accepts room ids and not room aliases.

I'll change this to make it more explicit that it's a room id (the module documentation covers this) in the test as well. But it's not used anywhere currently, it's only needed for the bot to start.
