From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-meta: add defaults for messenger
Date: Tue, 16 Jul 2024 18:51:27 +0000
Message-ID: <307803.rc1679918296@nixpkgs.nixlore.dev>
In-Reply-To: <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
References: <307803@nixpkgs.nixlore.dev> <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307803#discussion_r1679918296
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
> @@ -92,6 +92,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
>              };
>  
>              bridge.permissions."@${userName}:server" = "user";
> +            bridgemanagement_room_text.welcome = "Hello, I'm an mautrix bridge bot.";

There is no `bridgemanagement_room_text.welcome` option in mautrix-meta. Closest is `bridge.management_room_text.welcome`. Please run the tests after making changes to either the module or the changes. This, along the different checked message, fails the tests.

This message was to signify that this bot goes with the instagram instance `services.mautrix-meta.instances.instagram`, and not any other. If we were to add tests for different type than instagram, it could then have that welcome message instead, so it's obvious what bot is talking. I do not see a reason for this change.
