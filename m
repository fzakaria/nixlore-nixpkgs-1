From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/graphics: clarify assertion message for enable32Bit configuration
Date: Tue, 12 Nov 2024 03:12:46 +0000
Message-ID: <355033.rc1837424528@nixpkgs.nixlore.dev>
In-Reply-To: <355033.rc1835754622@nixpkgs.nixlore.dev>
References: <355033@nixpkgs.nixlore.dev> <355033.rc1835754622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355033#discussion_r1837424528
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/graphics.nix b/nixos/modules/hardware/graphics.nix
> @@ -101,7 +101,7 @@ in
>      assertions = [
>        {
>          assertion = cfg.enable32Bit -> pkgs.stdenv.hostPlatform.isx86_64;
> -        message = "`hardware.graphics.enable32Bit` only makes sense on a 64-bit system.";
> +        message = "`hardware.graphics.enable32Bit` only makes sense on a x86_64 system.";

> Something like that, yeah. Maybe drop the "currently" even.

Is there any chance that we may support to run 32bit applications on risv64 or aarch64 platform(?

I have asked some expert friends, it's hardly to see on non x86 platforms but just want to confirm once.
