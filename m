From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbor-diag: 0.8.8 -> 0.9.6
Date: Thu, 01 May 2025 11:18:44 +0000
Message-ID: <368903.rc2070165172@nixpkgs.nixlore.dev>
In-Reply-To: <368903.rc2052572789@nixpkgs.nixlore.dev>
References: <368903@nixpkgs.nixlore.dev> <368903.rc2052572789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368903#discussion_r2070165172
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/compactor/default.nix b/pkgs/applications/networking/compactor/default.nix
> @@ -39,6 +40,12 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
>      ./patches/add-a-space-after-type-in-check-response-opt-sh.patch
> +
> +    # https://github.com/dns-stats/compactor/pull/91
> +    (fetchpatch {
> +      url = "https://github.com/dns-stats/compactor/commit/7b6a93aa669f090952d2def77aaa05e685d0e094.patch";
> +      hash = "sha256-qRg2vmIoHrtD+6kTu43W/euCMjRrSzN9RsOXzgc/vh4=";
> +    })

> However, also happy to check in the patch here, or do sth else (maybe there already is something standard to do in this scenario and I missed it in the contributing docs?).

My reading of the section about vendoring patches at https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches tells me we should check in the patch in this case.
