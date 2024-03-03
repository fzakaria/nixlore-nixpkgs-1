From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: default EASYRSA_OPENSSL; add installCheckPhase
Date: Sun, 03 Mar 2024 01:07:17 +0000
Message-ID: <291470.rc1510122849@nixpkgs.nixlore.dev>
In-Reply-To: <291470.rc1508317487@nixpkgs.nixlore.dev>
References: <291470@nixpkgs.nixlore.dev> <291470.rc1508317487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291470#discussion_r1510122849
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/easyrsa/default.nix b/pkgs/tools/networking/easyrsa/default.nix
> @@ -36,6 +37,21 @@ stdenv.mkDerivation rec {
> [...]
> +    export EASYRSA_PASSOUT="$EASYRSA_PASSIN"
> +    export EASYRSA_REQ_CN='nixpkgs test CA'
> +    export EASYRSA_KEY_SIZE=3072
> +    export EASYRSA_ALGO=rsa
> +    export EASYRSA_DIGEST=sha512
> +    $out/bin/easyrsa init-pki
> +    $out/bin/easyrsa build-ca
> +    ${openssl.bin}/bin/openssl x509 -in pki/ca.crt -noout -subject | tee /dev/stderr | grep -zq "$EASYRSA_REQ_CN"

Weirdly I tried this and it didn't work, but I'll debug a bit more.
