From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil-unstable: unstable-2023-12-06 -> unstable-2025-05-13
Date: Thu, 19 Jun 2025 19:53:02 +0000
Message-ID: <414581.rc2157586571@nixpkgs.nixlore.dev>
In-Reply-To: <414581.patch.683935323935@nixpkgs.nixlore.dev>
References: <414581@nixpkgs.nixlore.dev> <414581.patch.683935323935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414581#discussion_r2157586571
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
> @@ -37,23 +37,26 @@ stdenv.mkDerivation rec {
> [...]
> +      cat > MANIFEST <<EOF
> +      gerbil_stamp_version=v${git-version}
> +      gambit_stamp_version=v${gambit-git-version}
> +      gambit_stamp_ymd=${gambit-stampYmd}
> +      gambit_stamp_hms=${gambit-stampHms}
> +      EOF
> +    ''
> +    + lib.optionalString (!(lib.hasPrefix "unstable" version)) ''

Also would be nice to have a commit message explaining this change.
