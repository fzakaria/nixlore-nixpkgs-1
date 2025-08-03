From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Sun, 03 Aug 2025 21:05:51 +0000
Message-ID: <424861.rc2250135856@nixpkgs.nixlore.dev>
In-Reply-To: <424861.rc2226082127@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev> <424861.rc2226082127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#discussion_r2250135856
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth-tpm2-totp.nix b/nixos/modules/system/boot/plymouth-tpm2-totp.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    meta.maintainers = with lib.maintainers; [ majiir ];
> +
> +    assertions = [
> +      {
> +        assertion = cfg.enable -> config.boot.initrd.systemd.enable;

Yep, that was redundant. Removed.
