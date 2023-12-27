From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 27 Dec 2023 08:35:12 +0000
Message-ID: <272865.rc1436844726@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1436844726
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +138,98 @@ let
> [...]
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = mdDoc ''
> +          The full path and filename of a PEM encoded TLS certificate.
> +          It will be used as either a client or server certificate,
> +          depending on the connection direction.
> +          This directive is required in a server context, but it may
> +          not be specified in a client context if TLS Verify Peer is

```suggestion
          not be specified in a client context if ${tlsLink "tls.verifyPeer" submodulePath} is
```
