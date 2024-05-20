From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apgdiff: build from source
Date: Mon, 20 May 2024 15:16:57 +0000
Message-ID: <312547.rc1606916310@nixpkgs.nixlore.dev>
In-Reply-To: <312547.rc1605909233@nixpkgs.nixlore.dev>
References: <312547@nixpkgs.nixlore.dev> <312547.rc1605909233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312547#discussion_r1606916310
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/apgdiff/default.nix b/pkgs/development/tools/database/apgdiff/default.nix
> @@ -1,22 +1,33 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/fordfrog/apgdiff/raw/release_${finalAttrs.version}/releases/apgdiff-${finalAttrs.version}.jar";
> -    sha256 = "sha256-6OempDmedl6LOwP/s5y0hOIxGDWHd7qM7/opW3UwQ+I=";
> +  src = fetchFromGitHub {
> +    sparseCheckout = [ "src" ];
> +    owner = "fordfrog";
> +    repo = "apgdiff";
> +    rev = "release_${version}";

Yep, it's a tag. Addressed, thanks!
