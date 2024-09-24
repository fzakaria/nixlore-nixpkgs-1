From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Tue, 24 Sep 2024 15:12:27 +0000
Message-ID: <339787.rc1773564501@nixpkgs.nixlore.dev>
In-Reply-To: <339787.rc1751023423@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.rc1751023423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1773564501
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -10,18 +16,65 @@ in
> [...]
> +      {
> +        assertion = !config.boot.plymouth.enable;
> +        message = "unl0kr will not work properly if plymouth is enabled.";
> +      }
> +      {
> +        assertion = !config.hardware.amdgpu.initrd.enable;
> +        message = "unl0kr may not work properly if video drivers are loaded on stage 1.";
> +      }

it does both on Steam Deck and desktop machine
