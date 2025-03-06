From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Thu, 06 Mar 2025 11:52:57 +0000
Message-ID: <378966.rc1983219037@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1982385457@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1982385457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1983219037
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/matrix-alertmanager.nix b/nixos/tests/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,154 @@
> [...]
> +    '';
> +    cert = runWithOpenSSL "matrix_cert.pem" ''
> +      openssl x509 \
> +        -req -in ${csr} \
> +        -CA ${ca_pem} -CAkey ${ca_key} \
> +        -CAcreateserial -out $out \
> +        -days 365
> +    '';

Ah, I didn't know about this, thanks for the hint! Updated the test to use the certs already present in the repo.
