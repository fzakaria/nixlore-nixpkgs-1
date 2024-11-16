From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: init at 1.7.34
Date: Sat, 16 Nov 2024 21:02:39 +0000
Message-ID: <309886.rc1845238881@nixpkgs.nixlore.dev>
In-Reply-To: <309886.rc1592968389@nixpkgs.nixlore.dev>
References: <309886@nixpkgs.nixlore.dev> <309886.rc1592968389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309886#discussion_r1845238881
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +      };
> +      aarch-64-linux = {
> +        name = "BombSquad_Linux_Arm64";
> +        sha1 = "7ba2266da8482b4609f3e1f7f37aa12de58fcf66";
> +      };
> +    }
> +    .${stdenv.system}
> +    or (throw "${stdenv.system} is unsupported.");

No, it really should have been `hostPlatform` instead. targetPlatform is the platform the package can compile code for. This package is not a compiler.
