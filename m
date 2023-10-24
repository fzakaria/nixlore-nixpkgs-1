From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:56:33 +0000
Message-ID: <263203.rc1370857010@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.6c800013bfe8@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.6c800013bfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370857010
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/strongswan-swanctl/module.nix b/nixos/modules/services/networking/strongswan-swanctl/module.nix
> @@ -43,21 +43,21 @@ in  {
> [...]
> -      mkdir -p '/etc/swanctl/rsa'      # PKCS#1 encoded RSA private keys
> -      mkdir -p '/etc/swanctl/ecdsa'    # Plain ECDSA private keys
> -      mkdir -p '/etc/swanctl/bliss'
> -      mkdir -p '/etc/swanctl/pkcs8'    # PKCS#8 encoded private keys of any type
> -      mkdir -p '/etc/swanctl/pkcs12'   # PKCS#12 containers
> -    '';
> +    systemd.tmpfiles.rules = [
> +      ''d "/etc/swanctl/x509" -''     # Trusted X.509 end entity certificates

I don't think the `-` or the quoting are needed?
