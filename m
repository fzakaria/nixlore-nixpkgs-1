From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Tue, 23 Jan 2024 16:08:59 +0000
Message-ID: <282470.rc1463529905@nixpkgs.nixlore.dev>
In-Reply-To: <282470.patch.bdb4a037270c@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev> <282470.patch.bdb4a037270c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#discussion_r1463529905
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    maintainers = with maintainers; [ raspher ];
> +  };
> +  peergos = fetchurl {
> +    url = "https://github.com/Peergos/web-ui/releases/download/v${version}/Peergos.jar";
> +    hash = "sha256-oCsUuFxTAL0vAabGggGhZHaF40A5TLfkT15HYPiKHlU=";
> +  };
> +in stdenv.mkDerivation rec {
> +  inherit meta peergos pname version;

This is all pretty minor feeling IMHO, but: 
- You probably don't want to inherit `peergos` as a property of the derivation (no need for that in order to use the sources below).
- You could move `pname` and `meta` back into the body of the derivation just leaving `version` and `peergos` in your `let` block since `peergos` is the only one that doesn't need to be a derivation property and `version` is the only variable the `fetchurl` call depends on.
