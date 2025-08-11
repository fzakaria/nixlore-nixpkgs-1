From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Mon, 11 Aug 2025 13:14:29 +0000
Message-ID: <424861.rc2266729257@nixpkgs.nixlore.dev>
In-Reply-To: <424861.rc2265840907@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev> <424861.rc2265840907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#discussion_r2266729257
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth-tpm2-totp.nix b/nixos/modules/system/boot/plymouth-tpm2-totp.nix
> @@ -0,0 +1,56 @@
> [...]
> +in
> +{
> +  options.boot.plymouth.tpm2-totp = {
> +    enable = lib.mkEnableOption "tpm2-totp using Plymouth" // {
> +      description = "Whether to display a TOTP during boot using tpm2-totp and Plymouth.";
> +    };
> +
> +    package = lib.mkPackageOption pkgs "tpm2-totp" { default = "tpm2-totp-with-plymouth"; };

No, `default` is correct.

This is how the option renders:

https://github.com/user-attachments/assets/eb5356ee-08f8-4fb0-8637-147c61eb5fc1
