From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Tue, 03 Sep 2024 18:34:12 +0000
Message-ID: <338373.rc1742503222@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1740949022@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1740949022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1742503222
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = passhole;
> +  installPhase = ''
> +    mkdir $out
> +    cp -rv ${passhole}/bin $out
> +  '';

Changed to directly use `python3.pkgs.buildPythonPackage` in https://github.com/NixOS/nixpkgs/commit/02ef20b162a1940641bc68fe8878eb5517691e62.
