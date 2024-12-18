From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noita-entangled-worlds: init at 0.32.5
Date: Wed, 18 Dec 2024 03:10:11 +0000
Message-ID: <365769.rc1889547834@nixpkgs.nixlore.dev>
In-Reply-To: <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
References: <365769@nixpkgs.nixlore.dev> <365769.patch.baeba6e0bd55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365769#discussion_r1889547834
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noita-entangled-worlds/package.nix b/pkgs/by-name/no/noita-entangled-worlds/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/IntQuant/noita_entangled_worlds/releases/download/v${version}/noita-proxy-linux.zip";
> +    sha256 = "sha256-Qx25tvmq/0NDvDnnqw+8HoQP5uzoMXKsK2PsiVntW+4=";
> +  };
> +
> +  # Include unzip and makeWrapper in the build environment
> +  nativeBuildInputs = [
> +    pkgs.unzip

I think you won't need to specify `unzip` if you leave the default `unpackPhase` alone.

More generally, you should be including dependencies in the argument set on line 1, instead of including `pkgs` there and indirectly depending on things via that.
