From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: init
Date: Fri, 08 Nov 2024 20:22:36 +0000
Message-ID: <354029.rc1835020927@nixpkgs.nixlore.dev>
In-Reply-To: <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
References: <354029@nixpkgs.nixlore.dev> <354029.patch.9e6ece3ee14c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354029#discussion_r1835020927
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -0,0 +1,270 @@
> [...]
> +    if lock_profile:
> +        # Using `nix-env --list-generations` needs root to lock the profile
> +        # TODO: do we actually need to lock profile for e.g.: rollback?
> +        # https://github.com/NixOS/nix/issues/5144
> +        r = run(
> +            ["nix-env", "-p", str(profile.path), "--list-generations"],
> +            text=True,
> +            capture_output=True,

Add `check=True`.
