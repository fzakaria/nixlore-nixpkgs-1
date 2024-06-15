From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Sat, 15 Jun 2024 14:23:21 +0000
Message-ID: <319516.rc1641195808@nixpkgs.nixlore.dev>
In-Reply-To: <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.patch.4c7c3ceb124b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1641195808
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -126,95 +148,113 @@ let
> [...]
> -        type = types.nullOr types.str;
> +        type = lib.types.nullOr lib.types.str;
>          default = null;
>        };
> 
> -      tlsVerifyCertificate = mkOption {
> +      tlsVerifyCertificate = lib.mkOption {
>          description = "Whether to verify the TLS certificate of the server. It might be useful to set this to `false` when working with the `tlsSNI` option.";

It would be very nice if we could add a note here about how this might be useful to disable when using tls with self signed certificates. Considering a lot of people might use self signed certs for this, I'd even consider disabling it by default.
