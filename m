From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apgdiff: build from source
Date: Sat, 18 May 2024 23:03:13 +0000
Message-ID: <312547.rc1605909233@nixpkgs.nixlore.dev>
In-Reply-To: <312547.patch.b9756872bd1a@nixpkgs.nixlore.dev>
References: <312547@nixpkgs.nixlore.dev> <312547.patch.b9756872bd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312547#discussion_r1605909233
X-GitHub-Login: Qyriad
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

If this a tag, it should be `refs/tags/release_${version}`, or if a branch, it should be `refs/heads/release_${version}`; otherwise update bots sometimes get confused.
