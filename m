From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 18 Mar 2025 12:34:13 +0000
Message-ID: <388514.rc2000947547@nixpkgs.nixlore.dev>
In-Reply-To: <388514@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2000947547
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fw-fanctrl.nix b/nixos/modules/services/hardware/fw-fanctrl.nix
> @@ -0,0 +1,129 @@
> [...]
> +  cfg = config.hardware.fw-fanctrl;
> +  defaultConfig = builtins.fromJSON (
> +    builtins.readFile "${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json"
> +  );
> +in
> +{
> +  options.hardware.fw-fanctrl = {
> +    enable = lib.mkOption {

Please use lib.mkEnableOption
