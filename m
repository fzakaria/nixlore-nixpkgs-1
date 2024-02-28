From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Wed, 28 Feb 2024 23:00:28 +0000
Message-ID: <292025.rc1506777057@nixpkgs.nixlore.dev>
In-Reply-To: <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.patch.2af073f71605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506777057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +138,99 @@ let
> [...]
> +          Any client certificate signed by a known-CA will be accepted.
> +          Additionally, the client's X509 certificate Common Name must meet the value of the Address directive.
> +          If ${tlsLink "tls.allowedCN" submodulePath} is used,
> +          the client's x509 certificate Common Name must also correspond to
> +          one of the CN specified in the ${tlsLink "tls.allowedCN" submodulePath} directive.
> +          This directive is valid only for a server and not in client context.
> +
> +          Standard from Bacula is `true`.

Why not default to true then?
