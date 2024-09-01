From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Sun, 01 Sep 2024 14:32:21 +0000
Message-ID: <336901.rc1740122220@nixpkgs.nixlore.dev>
In-Reply-To: <336901.rc1740104056@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.rc1740104056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1740122220
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mjolnir.nix b/nixos/tests/matrix/mjolnir.nix
> @@ -109,8 +109,8 @@ import ../make-test-python.nix (
>          environment.systemPackages = [
>            (pkgs.writers.writePython3Bin "create_management_room_and_invite_mjolnir"
>              { libraries = with pkgs.python3Packages; [
> -                matrix-nio
> -              ] ++ matrix-nio.optional-dependencies.e2e;
> +                (matrix-nio.override { withOlm = true; })
> +              ];

Apologies, I missed that part above!

I agree that the additional safety-net of running the tests then is a good idea. And Sandro is right, the setup hooks should catch conflicting packages in the first place. While I still think the solution is kinda messy, I don't know a better way to do this and the situation we're in is also kind of messy.

One may argue that we could just keep these two packages being marked as insecure, but apparently most of the other folks here have a different take on this and it's not a hill worth dying on.

Resolving.
