From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/xen: declarative `libxenlight`, part I
Date: Tue, 10 Dec 2024 16:34:58 +0000
Message-ID: <363388.rc1878436719@nixpkgs.nixlore.dev>
In-Reply-To: <363388.rc1877453148@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev> <363388.rc1877453148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388#discussion_r1878436719
X-GitHub-Login: SigmaSquadron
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

Fixed. Hexa told me about using `attrByPath` for such potentially ephemeral settings. The boolean error was because I suck at making assertions.
