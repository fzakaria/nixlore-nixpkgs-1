From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Wed, 17 Jul 2024 19:48:13 +0000
Message-ID: <328002.rc1681640293@nixpkgs.nixlore.dev>
In-Reply-To: <328002.patch.6f395160a99d@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.patch.6f395160a99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1681640293
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -63,76 +53,149 @@ in
> [...]
> -        example = "/path/to/your/key.pem";
> -        description = "TLS private key file. TLS will be disabled unless this option is set";
> -      };
> -
> -      listenerExtraConfig = mkOption {
> -        type = types.lines;
> -        default = ''
> -          tls_min_version = "tls12"

this was removed because this is already the default value `vault` uses and therefore redundant

source: https://developer.hashicorp.com/vault/docs/configuration/listener/tcp#tls_min_version
