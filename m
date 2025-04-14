From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Mon, 14 Apr 2025 05:11:03 +0000
Message-ID: <395855.rc2041425415@nixpkgs.nixlore.dev>
In-Reply-To: <395855.patch.b8402295a4cb@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.patch.b8402295a4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2041425415
X-GitHub-Login: NotAShelf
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

What if the entries are not unique? I can imagine at least one scenario where the `security.lsm` list is implicitly concatted with, e.g., a Nixpkgs module or a 3rd party flake that tries to set it. We should be more strict here imo.
