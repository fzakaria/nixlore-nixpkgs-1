From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Thu, 05 Dec 2024 16:39:00 +0000
Message-ID: <361364.rc1871726207@nixpkgs.nixlore.dev>
In-Reply-To: <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1871726207
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,63 +1,96 @@
> [...]
> -    hash = "sha256-IdpSRb66G+WzTv/BC29r2OjO1b4VdWbV6OSzOoiFAO0=";
> +    hash = "sha256-W1Ap6yTryBDozKe3aO413Fu0RBul9kEA9ACUTdYyOKM=";
>    };
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  postPatch =
> +    let
> +      udevadm = lib.getExe' systemd "udevadm";

I know you're doing this to avoid repeating yourself, but I suspect being congruent with the other calls is more valuable than saving two lookups.

I suggest either:

- inline `udevadm` like the other dependencies, or
- make variables for all the dependencies like `chmodPath = lib.getExe' toybox "chmod"` and use them (`${ chmodPath }`) for all substitutions below.
