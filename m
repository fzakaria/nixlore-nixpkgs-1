From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/yubikey-manager: init
Date: Wed, 03 Sep 2025 21:24:21 +0000
Message-ID: <425142.rc2320253909@nixpkgs.nixlore.dev>
In-Reply-To: <425142.patch.ee651b16cb7d@nixpkgs.nixlore.dev>
References: <425142@nixpkgs.nixlore.dev> <425142.patch.ee651b16cb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425142#discussion_r2320253909
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/yubikey-manager.nix b/nixos/modules/programs/yubikey-manager.nix
> @@ -0,0 +1,29 @@
> [...]
> +  options = {
> +    programs.yubikey-manager = {
> +      enable = lib.mkEnableOption "yubikey-manager";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

The `package` option is not defined.
