From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasticity: fix build
Date: Sun, 23 Mar 2025 08:28:16 +0000
Message-ID: <384389.rc2009046744@nixpkgs.nixlore.dev>
In-Reply-To: <384389.patch.d7d157aa7f84@nixpkgs.nixlore.dev>
References: <384389@nixpkgs.nixlore.dev> <384389.patch.d7d157aa7f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384389#discussion_r2009046744
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -43,6 +43,9 @@ stdenv.mkDerivation rec {
>  
>    passthru.updateScript = ./update.sh;
>  
> +  # Workaround: otherwise the build fails with broken symlinks
> +  dontCheckForBrokenSymlinks = true;

I would add `rm -r $out/lib/.build-id` to the `installPhase` instead.
