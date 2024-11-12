From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mindustry: fix build on non x86 device
Date: Tue, 12 Nov 2024 08:46:53 +0000
Message-ID: <355174.rc1837696279@nixpkgs.nixlore.dev>
In-Reply-To: <355174.rc1837498313@nixpkgs.nixlore.dev>
References: <355174@nixpkgs.nixlore.dev> <355174.rc1837498313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355174#discussion_r1837696279
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
> @@ -0,0 +1,276 @@
> [...]
> +in
> +assert lib.assertMsg (
> +  enableClient || enableServer
> +) "mindustry: at least one of 'enableClient' and 'enableServer' must be true";
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  unpackPhase = ''

Oh OK ! Thanks for fixing it already.
