From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Mon, 14 Apr 2025 14:26:44 +0000
Message-ID: <395855.rc2042256603@nixpkgs.nixlore.dev>
In-Reply-To: <395855.rc2041425415@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.rc2041425415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2042256603
X-GitHub-Login: RossComputerGuy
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

With the kernel parameters? I'm not sure if there's a reliable way to do it that also wouldn't cause infinite recursion.
