From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Tue, 25 Feb 2025 19:28:28 +0000
Message-ID: <380683.rc1970405225@nixpkgs.nixlore.dev>
In-Reply-To: <380683.patch.0f1794375126@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev> <380683.patch.0f1794375126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#discussion_r1970405225
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/hooks.nix b/pkgs/test/stdenv/hooks.nix
> @@ -7,6 +7,7 @@
>  # ordering should match defaultNativeBuildInputs
>  
>  {
> +  no-broken-symlinks = import ./no-broken-symlinks.nix { inherit stdenv lib pkgs; };

For the sake of a smaller diff, you can leave this line where it was previously -- keys in attribute sets are sorted lexicographically, so it doesn't matter where you move this to.
