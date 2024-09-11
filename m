From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turn-rs: init at 3.1.0
Date: Wed, 11 Sep 2024 02:57:25 +0000
Message-ID: <338928.rc1753043944@nixpkgs.nixlore.dev>
In-Reply-To: <338928.patch.1a742a9f8022@nixpkgs.nixlore.dev>
References: <338928@nixpkgs.nixlore.dev> <338928.patch.1a742a9f8022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338928#discussion_r1753043944
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/turn-rs.nix b/nixos/modules/services/misc/turn-rs.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +let
> +  cfg = config.services.turn-rs;
> +  configFile = pkgs.writeText "config.toml" cfg.settings;
> +in
> +{
> +  options.services.turn-rs = {
> +    enable = lib.mkOption {

consider using `lib.mkEnableOption`
