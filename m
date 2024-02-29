From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Thu, 29 Feb 2024 04:22:35 +0000
Message-ID: <292025.rc1506974637@nixpkgs.nixlore.dev>
In-Reply-To: <292025.rc1506777057@nixpkgs.nixlore.dev>
References: <292025@nixpkgs.nixlore.dev> <292025.rc1506777057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292025#discussion_r1506974637
X-GitHub-Login: RaHoni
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

I default to null because I don't generate the option  with null. This is because that way when bacula changes their default this will still reflect this.
