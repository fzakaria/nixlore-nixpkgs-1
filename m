From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Mon, 14 Apr 2025 08:18:10 +0000
Message-ID: <395855.rc2041644643@nixpkgs.nixlore.dev>
In-Reply-To: <395855.rc2041425415@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.rc2041425415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2041644643
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/default.nix b/nixos/modules/security/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +        A list of the LSMs to initialize.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf (lib.lists.length cfg.lsm > 0) {
> +    boot.kernelParams = [
> +      "lsm=${lib.concatStringsSep "," cfg.lsm}"

Probably should set an assertion to blow up eval if there is a duplicate. That is an error.
