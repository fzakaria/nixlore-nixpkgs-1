From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 28 Feb 2024 22:59:38 +0000
Message-ID: <292025.rc1506776477@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506776477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +138,99 @@ let
> [...]
> +      caCertificateFile = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = mdDoc ''
> +        The path specifying a PEM encoded TLS CA certificate(s).
> +        Multiple certificates are permitted in the file.
> +        One of TLS CA Certificate File or TLS CA Certificate Dir are required in a server context, unless
> +        ${tlsLink "tls.verifyPeer" submodulePath} is false, and are always required in a client context.

```suggestion
          The path specifying a PEM encoded TLS CA certificate(s).
          Multiple certificates are permitted in the file.
          One of TLS CA Certificate File or TLS CA Certificate Dir are required in a server context, unless
          ${tlsLink "tls.verifyPeer" submodulePath} is false, and are always required in a client context.
```
