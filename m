From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyrsa: default EASYRSA_OPENSSL; add installCheckPhase
Date: Thu, 29 Feb 2024 23:46:12 +0000
Message-ID: <291470.rc1508317487@nixpkgs.nixlore.dev>
In-Reply-To: <291470.patch.c9b61a32059f@nixpkgs.nixlore.dev>
References: <291470@nixpkgs.nixlore.dev> <291470.patch.c9b61a32059f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291470#discussion_r1508317487
X-GitHub-Login: SuperSandro2000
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

```suggestion
    openssl x509 -in pki/ca.crt -noout -subject | tee /dev/stderr | grep -zq "$EASYRSA_REQ_CN"
```

otherwise the addition to nativeCheckInputs is inneffective
