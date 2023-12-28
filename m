From: "RaHoni" <RaHoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] TLS Support for Bacula
Date: Thu, 28 Dec 2023 18:53:55 +0000
Message-ID: <272865.rc1437833208@nixpkgs.nixlore.dev>
In-Reply-To: <272865.rc1437816741@nixpkgs.nixlore.dev>
References: <272865@nixpkgs.nixlore.dev> <272865.rc1437816741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272865#discussion_r1437833208
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -108,13 +138,99 @@ let
> [...]
> +        type = types.listOf types.str;
> +        default = [ ];
> +        description = mdDoc ''
> +          Common name attribute of allowed peer certificates.
> +          This directive is valid for a server and in a client context.
> +          If this directive is specified, the peer certificate will be verified against this list.
> +          In the case this directive is configured on a server side, the allowed
> +          CN list will not be checked if ${tlsLink "tls.verifyPeer"} is false.

Thanks for finding it otherwise I would have searched it my self
