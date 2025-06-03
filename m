From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mjolnir: 1.9.2 -> 1.10.0, add RossComputerGuy as maintainer
Date: Tue, 03 Jun 2025 01:16:22 +0000
Message-ID: <410414.rc2122414783@nixpkgs.nixlore.dev>
In-Reply-To: <410414.patch.8e6dc4411612@nixpkgs.nixlore.dev>
References: <410414@nixpkgs.nixlore.dev> <410414.patch.8e6dc4411612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410414#discussion_r2122414783
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mj/mjolnir/package.nix b/pkgs/by-name/mj/mjolnir/package.nix
> @@ -1,52 +1,92 @@
> [...]
> +      };
> +      x86_64-darwin = fetchurl {
> +        url = "https://storage.googleapis.com/tensorflow/libtensorflow/libtensorflow-cpu-darwin-x86_64-2.9.1.tar.gz";
> +        hash = "sha256-Vvg9MyC6D2mqr9bAWGReG3+8dfuaP8Nta+mN4SkcoiY=";
> +      };
> +    }
> +    ."${stdenv.hostPlatform.system}"
> +      or (throw "Missing tfjs support for ${stdenv.hostPlatform.system}");

Tensorflow 2.9.1 is from May 2022. 

The number of security issues between this version and the current 2.19.0 is astronomical.

Is this the version upstream is using? Can we use anything newer? Can we nudge upstream to get their act together?
