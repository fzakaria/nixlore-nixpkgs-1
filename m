From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 01:47:51 +0000
Message-ID: <378966.rc1951861996@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.4d68e0da82ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1951861996
X-GitHub-Login: jfly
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

I'm not very familiar with matrix. Is "123" a room name? How does this relate to the "alertmanager" room you create below in "create_room_and_join"?
