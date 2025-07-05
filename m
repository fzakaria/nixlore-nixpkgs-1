From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: add programs entry for enabling nautilus integration
Date: Sat, 05 Jul 2025 15:19:23 +0000
Message-ID: <416710.rc2187367920@nixpkgs.nixlore.dev>
In-Reply-To: <416710.patch.578f52cc33e8@nixpkgs.nixlore.dev>
References: <416710@nixpkgs.nixlore.dev> <416710.patch.578f52cc33e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416710#discussion_r2187367920
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/packet.nix b/nixos/modules/programs/packet.nix
> @@ -0,0 +1,22 @@
> [...]
> +  options = {
> +    programs.packet.enable = lib.mkEnableOption "the Packet Quick Share client for Linux";
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [
> +      pkgs.packet
> +      pkgs.nautilus-python

I always prefer to see "package" options alongside the enable option, whenever we are installing specific packages. Such options allow end users to easily apply overrides, or use a different version, without needing to globally overlay their pkgs instance.

E.g.

```nix
{
  enable = lib mkEnableOption "...";
  package = lib.mkPackageOprion pkgs "Packet Quick Share" {
    default = "packet";
  };
  nautilusPythonPackage = lib.mkPackageOprion pkgs "Nautilus Python" {
    default = "nautilus-python";
  };
}
```
