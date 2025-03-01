From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mochi: init at 1.18.7
Date: Sat, 01 Mar 2025 20:21:35 +0000
Message-ID: <386106.rc1976485675@nixpkgs.nixlore.dev>
In-Reply-To: <386106.rc1976460064@nixpkgs.nixlore.dev>
References: <386106@nixpkgs.nixlore.dev> <386106.rc1976460064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386106#discussion_r1976485675
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  };
> +
> +  darwin = stdenvNoCC.mkDerivation {
> +    inherit pname version meta;
> +
> +    src = fetchzip {
> +      url = "https://mochi.cards/releases/Mochi-${version}.dmg";
> +      hash = "sha256-GFQR3rrGyhWwJ7wIKQuXhN3KTgYIMsbzJZsSmi6phcA=";

bad hash, i dont have a mac rn, so i just used my nixos machine to get the hash...it appears btrfs is case-insensitive while apfs isnt?

(7zz does show "incompatible_features: CASE_INSENSITIVE" in the output hm) 

i got a friend with a mac to check and they got the same hash so...i guess i'll switch it to that
