From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Tue, 11 Mar 2025 02:43:50 +0000
Message-ID: <386878.rc1988280027@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1986319550@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1986319550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1988280027
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,261 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.openbao;
> +  opt = options.services.openbao;
> +
> +  configFile = pkgs.writeText "openbao.hcl" ''

How does RFC42 style config integrate with the existing config? Does the new `settings` completely replace all relevant settings?

What about `storagePath`? The Asserts?
