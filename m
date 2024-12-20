From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Fri, 20 Dec 2024 17:45:43 +0000
Message-ID: <341663.rc1894219978@nixpkgs.nixlore.dev>
In-Reply-To: <341663.patch.1ce7180d6017@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev> <341663.patch.1ce7180d6017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#discussion_r1894219978
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -236,19 +262,23 @@ let
> [...]
>      assert assertMsg (values.generatePrivateKeyFile == false || values.privateKeyFile != null) "generatePrivateKeyFile requires privateKeyFile to be set";
>      let
> -      generateKeyScriptFile = if values.generatePrivateKeyFile then writeScriptFile "generatePrivateKey.sh" (generatePrivateKeyScript values.privateKeyFile) else null;
> +      wgBin = {
> +        wireguard = "wg";
> +        amneziawg = "awg";
> +      }.${values.type};
> +      generateKeyScriptFile = if values.generatePrivateKeyFile then writeScriptFile "generatePrivateKey.sh" (generatePrivateKeyScript values.privateKeyFile wgBin) else null;

Are you sure this line is `nixfmt`'d properly?
