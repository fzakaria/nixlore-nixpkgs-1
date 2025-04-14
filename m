From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Mon, 14 Apr 2025 16:55:08 +0000
Message-ID: <395855.rc2042535497@nixpkgs.nixlore.dev>
In-Reply-To: <395855.rc2041425415@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.rc2041425415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2042535497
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

You can just use `assertions =` in the module, I think? Probably something involving lib.lists.unique on the lsm attribute.
