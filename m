From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 27 Dec 2023 08:35:02 +0000
Message-ID: <272865.rc1436844646@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1436844646
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +138,98 @@ let
> [...]
> +        description = mdDoc ''
> +          Verify peer certificate.
> +          Instructs server to request and verify the client's X.509 certificate.
> +          Any client certificate signed by a known-CA will be accepted.
> +          Additionally, the client's X509 certificate Common Name must meet the value of the Address directive.
> +          If the TLSAllowed CN configuration directive is used,
> +          the client's x509 certificate Common Name must also correspond to
> +          one of the CN specified in the TLS Allowed CN directive.

```suggestion
          one of the CN specified in the ${tlsLink "tls.allowedCN" submodulePath} directive.
```
