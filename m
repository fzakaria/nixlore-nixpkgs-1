From: "KristianAN" <KristianAN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Thu, 29 Aug 2024 08:47:48 +0000
Message-ID: <321599.rc1735821714@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1735500705@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1735500705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1735821714
X-GitHub-Login: KristianAN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "bleep";
> +  version = "0.0.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/oyvindberg/bleep/releases/download/v${version}/bleep-${platform}.tar.gz";
> +    sha256 = hash;
> +  };

I changed to NoCC. Bleep builds bleep itself (including graalvm-native-image packaging) and I have no idea on how I would bootstrap this.
