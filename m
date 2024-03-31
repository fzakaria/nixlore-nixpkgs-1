From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sun, 31 Mar 2024 05:03:24 +0000
Message-ID: <300402.rc1545545398@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1545545398
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
> @@ -6,17 +6,23 @@
> [...]
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "dwarf-therapist";
> -  version = "41.2.2";
> +
> +  # 41.2.5 is the last version to support Dwarf Fortress 0.47.
> +  version = if isV50 then "42.1.5" else "41.2.5";

Not a typo.
