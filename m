From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatsu-dl: init at v 0.5
Date: Fri, 24 Jan 2025 14:13:51 +0000
Message-ID: <375562.rc1928745772@nixpkgs.nixlore.dev>
In-Reply-To: <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
References: <375562@nixpkgs.nixlore.dev> <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375562#discussion_r1928745772
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotatsu-dl/package.nix b/pkgs/by-name/ko/kotatsu-dl/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +pkgs.stdenv.mkDerivation rec {
> +  pname = "kotatsu-dl";
> +  version = "0.5";
> +
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/KotatsuApp/kotatsu-dl/releases/download/v${version}/kotatsu-dl.jar";
> +    sha256 = "sha256-GI/PLt8wbVs2R78PbQg/9/Rea33j6CFQjuqhYIQGimM=";
> +  };

It would be better to build from source and use `fetchFromGithub` as the fetcher.

See [general guidelines for Java packages](https://nixos.org/manual/nixpkgs/stable/#sec-language-java).
