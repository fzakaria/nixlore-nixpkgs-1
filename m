From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: update TSA_URL
Date: Tue, 01 Oct 2024 08:14:44 +0000
Message-ID: <345532.rc1782312325@nixpkgs.nixlore.dev>
In-Reply-To: <345532.rc1781856470@nixpkgs.nixlore.dev>
References: <345532@nixpkgs.nixlore.dev> <345532.rc1781856470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345532#discussion_r1782312325
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdigidocpp/default.nix b/pkgs/development/libraries/libdigidocpp/default.nix
> @@ -19,6 +19,14 @@ stdenv.mkDerivation rec {
> [...]
>    outputs = [ "out" "lib" "dev" "bin" ];
>  
> +  # Cherry-pick of
> +  # https://github.com/open-eid/libdigidocpp/commit/2b5db855ba3ceb9bae1f11589ea1aea22bb7595a
> +  # Fixes https://github.com/NixOS/nixpkgs/issues/334397
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'TSA_URL "http://dd-at.ria.ee/tsa"' 'TSA_URL "https://eid-dd.ria.ee/ts"'

Will update to `replace-fail`. This manual substitution should be removed once we bump to a new release.
