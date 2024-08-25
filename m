From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Sun, 25 Aug 2024 14:18:51 +0000
Message-ID: <324911.rc1730368205@nixpkgs.nixlore.dev>
In-Reply-To: <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.patch.9e5f77a3e27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1730368205
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -1,213 +1,907 @@
> [...]
> +  config = lib.modules.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = pkgs.stdenv.isx86_64;
> +        message = "Xen is currently not supported on ${pkgs.stdenv.hostPlatform.system}.";
> +      }
> +      {
> +        assertion = config.boot.loader.systemd-boot.enable;

```suggestion
        assertion = config.boot.loader.systemd-boot.enable || (config.boot ? lanzaboote) && config.boot.lanzaboote.enable;
```

It is not terribly broken on lanzaboote, It just boots NixOS without Xen, adding this here to remove that change from my nixpkgs fork, this is the only change needed to make upstream lanzaboote nixosModule from my branch work (https://github.com/nix-community/lanzaboote/pull/387).
