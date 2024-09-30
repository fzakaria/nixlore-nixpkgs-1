From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdigidocpp: update TSA_URL
Date: Mon, 30 Sep 2024 22:34:31 +0000
Message-ID: <345532.rc1781856470@nixpkgs.nixlore.dev>
In-Reply-To: <345532.patch.f031a7549817@nixpkgs.nixlore.dev>
References: <345532@nixpkgs.nixlore.dev> <345532.patch.f031a7549817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345532#discussion_r1781856470
X-GitHub-Login: h7x4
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

Not sure if `warn` or `fail` is best. Not blocking either way

```suggestion
      --replace-warn 'TSA_URL "http://dd-at.ria.ee/tsa"' 'TSA_URL "https://eid-dd.ria.ee/ts"'
```
