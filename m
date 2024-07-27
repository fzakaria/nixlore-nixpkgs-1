From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Sat, 27 Jul 2024 17:34:37 +0000
Message-ID: <328669.rc1693994074@nixpkgs.nixlore.dev>
In-Reply-To: <328669.rc1693636586@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.rc1693636586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1693994074
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dependency-track.nix b/nixos/tests/dependency-track.nix
> @@ -0,0 +1,65 @@
> [...]
> +              done
> +            '';
> +          };
> +          services.dependency-track = {
> +            enable = true;
> +            port = dependencyTrackPort;
> +            nginx.domain = "localhost";
> +            database.passwordFile = "${pkgs.writeText "dbPassword" ''wzf6\"vO"Cb\nP>p#6;c&o?eu=q'THE'''H''''E''}";

Change the majority to hunter2, the `'THE'''H''''E` is testing for the escapement in the Postgres setup unit.
