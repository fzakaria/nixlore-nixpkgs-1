From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/xen: declarative `libxenlight`, part I
Date: Tue, 10 Dec 2024 07:02:40 +0000
Message-ID: <363388.rc1877453148@nixpkgs.nixlore.dev>
In-Reply-To: <363388.patch.10f0e40444ea@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev> <363388.patch.10f0e40444ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388#discussion_r1877453148
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen/xl.nix b/nixos/modules/virtualisation/xen/xl.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  ## Implementation ##
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.dom0Resources.memory != 0 -> !cfg.settings.autoballoon == "on";

The type and the default value of this `autoballoon` is not defined, so if I have `dom0Resources` I will receive `error: attribute 'autoballoon' missing`, and if I set `autoballoon = "off";` I will get `error: expected a Boolean but found a string: "off"`
