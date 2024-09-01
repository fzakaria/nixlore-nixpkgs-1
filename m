From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Sun, 01 Sep 2024 14:17:28 +0000
Message-ID: <336901.rc1740116269@nixpkgs.nixlore.dev>
In-Reply-To: <336901.rc1740104056@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.rc1740104056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1740116269
X-GitHub-Login: emilazy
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

That would mean that the libolm functionality would be used without its tests having been run, which is the invariant I’m trying to maintain. We could just disable the encryption‐related tests unconditionally, but given that it is probably going to be quite a long time before all of these bridges are using something else, it’s pretty critical functionality, and there are a lot of those tests, that feels like it would be a regression. I’m happy to do that if people really don’t like this solution and don’t think testing the encryption functionality is important, and I’m up for considering any better way to achieve the invariant, but that’s why it’s structured the way it is currently.
