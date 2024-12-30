From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Mon, 30 Dec 2024 14:05:16 +0000
Message-ID: <341663.rc1899566589@nixpkgs.nixlore.dev>
In-Reply-To: <341663.rc1894219978@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev> <341663.rc1894219978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#discussion_r1899566589
X-GitHub-Login: AveryanAlex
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

Now - yes :)
