From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/plymouth-tpm2-totp: init
Date: Mon, 11 Aug 2025 06:55:45 +0000
Message-ID: <424861.rc2265840907@nixpkgs.nixlore.dev>
In-Reply-To: <424861.patch.b5bbf6f901d3@nixpkgs.nixlore.dev>
References: <424861@nixpkgs.nixlore.dev> <424861.patch.b5bbf6f901d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424861#discussion_r2265840907
X-GitHub-Login: misuzu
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

This looks like an example? 
```suggestion
    package = lib.mkPackageOption pkgs "tpm2-totp" { example = "tpm2-totp-with-plymouth"; };
```
