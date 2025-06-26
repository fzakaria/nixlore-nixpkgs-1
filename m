From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Thu, 26 Jun 2025 13:23:05 +0000
Message-ID: <388514.rc2169065952@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2169065952
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,131 @@
> [...]
> +      after = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +        ExecStart =
> +          let
> +            configFile =
> +              if cfg.config == { } then

Since the `config` option is a non-empty submodule I don't think this can ever be `true`. Even if you do something like `hardware.fw-fanctrl.config = lib.mkForce { };` you still get an attrset with the default values of the submodule options.

Perhaps it makes more sense to merge the default config with the user-specified config instead (e.g. using `jq`).
