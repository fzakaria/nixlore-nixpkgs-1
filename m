From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iptsd: init
Date: Sun, 15 Oct 2023 02:05:12 +0000
Message-ID: <261135.rc1359706870@nixpkgs.nixlore.dev>
In-Reply-To: <261135.patch.04b6bd2def3b@nixpkgs.nixlore.dev>
References: <261135@nixpkgs.nixlore.dev> <261135.patch.04b6bd2def3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261135#discussion_r1359706870
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/iptsd.nix b/nixos/modules/services/hardware/iptsd.nix
> @@ -0,0 +1,53 @@
> [...]
> +  cfg = config.services.iptsd;
> +  format = pkgs.formats.ini { };
> +  configFile = format.generate "iptsd.conf" cfg.config;
> +in {
> +  options.services.iptsd = {
> +    enable = lib.mkEnableOption (lib.mdDoc "the userspace daemon for Intel Precise Touch & Stylus");
> +
> +    config = lib.mkOption {

Should this be
```suggestion
    settings = lib.mkOption {
```
because of https://github.com/NixOS/rfcs/pull/42?
