From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 27 Dec 2023 08:38:20 +0000
Message-ID: <272865.rc1436846421@nixpkgs.nixlore.dev>
In-Reply-To: <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.patch.e6eb5882fdda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1436846421
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +138,98 @@ let
> [...]
> +      caCertificateFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = mdDoc ''
> +        The path specifying a PEM encoded TLS CA certificate(s).
> +        Multiple certificates are permitted in the file.
> +        One of TLS CA Certificate File or TLS CA Certificate Dir are required in a server context, unless TLS
> +        verifyPeer is set to no, and are always required in a client context.

```suggestion
        One of TLS CA Certificate File or TLS CA Certificate Dir are required in a server context, 
        unless ${tlsLink "tls.verifyPeer" submodulePath} is set to false, and are always required in a client context.
```
