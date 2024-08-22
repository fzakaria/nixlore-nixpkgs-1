From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia-container-toolkit: only mount existing paths in the host
Date: Thu, 22 Aug 2024 17:31:41 +0000
Message-ID: <319772.rc1727550408@nixpkgs.nixlore.dev>
In-Reply-To: <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
References: <319772@nixpkgs.nixlore.dev> <319772.patch.f72b7b56fb6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319772#discussion_r1727550408
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nvidia-container-toolkit.nix b/nixos/tests/nvidia-container-toolkit.nix
> @@ -0,0 +1,177 @@
> [...]
> +        { config, ... }:
> +        {
> +          environment.systemPackages = with pkgs; [ jq ];
> +          hardware = {
> +            inherit nvidia-container-toolkit;
> +            nvidia = {
> +              open = true;
> +              package = config.boot.kernelPackages.nvidiaPackages.stable.open;

Ehhh it's stupid that `open` doesn't change the default to... an open driver
