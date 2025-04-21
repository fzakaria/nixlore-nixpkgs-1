From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbor-diag: 0.8.8 -> 0.9.6
Date: Mon, 21 Apr 2025 17:17:07 +0000
Message-ID: <368903.rc2052736428@nixpkgs.nixlore.dev>
In-Reply-To: <368903.rc2052572789@nixpkgs.nixlore.dev>
References: <368903@nixpkgs.nixlore.dev> <368903.rc2052572789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368903#discussion_r2052736428
X-GitHub-Login: amesgen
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

I had created a tag for that commit https://github.com/amesgen/compactor/releases/tag/cbor-diag-regen-0 such that it doesn't vanish when the PR is merged, so as long as I don't delete my fork, we should be fine. However, also happy to check in the patch here, or do sth else (maybe there already is something standard to do in this scenario and I missed it in the contributing docs?).
