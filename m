From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Sun, 01 Sep 2024 13:21:19 +0000
Message-ID: <336901.rc1740104056@nixpkgs.nixlore.dev>
In-Reply-To: <336901.patch.343ad0ee4a13@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.patch.343ad0ee4a13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1740104056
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

Can't we use the old approach here of adding optional dependencies? That we we'd no longer risk having two distinct matrix-nios / mautrix packages in an env.
