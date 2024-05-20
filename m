From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Mon, 20 May 2024 20:05:17 +0000
Message-ID: <312447.rc1607218427@nixpkgs.nixlore.dev>
In-Reply-To: <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev> <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447#discussion_r1607218427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
> @@ -35,43 +30,46 @@ stdenv.mkDerivation rec {
> [...]
> -    substituteInPlace ./sites/CMakeLists.txt --replace "npm install" "npm run build"
> -
> -    # remove the vendored catch2
> -    rm -rf tests/src/vendor/catch
> -
> -    # link the catch2 sources from nixpkgs
> -    ln -sf ${catch2.src} tests/src/vendor/catch
> +    substituteInPlace ./sites/CMakeLists.txt --replace-warn "npm install" "npm run build"

```suggestion
    substituteInPlace ./sites/CMakeLists.txt --replace-fail "npm install" "npm run build"
```
