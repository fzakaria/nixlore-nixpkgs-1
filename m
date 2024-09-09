From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/unl0kr: add settings to the unl0kr module
Date: Mon, 09 Sep 2024 22:44:01 +0000
Message-ID: <339787.rc1751023423@nixpkgs.nixlore.dev>
In-Reply-To: <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
References: <339787@nixpkgs.nixlore.dev> <339787.patch.29449deaf781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339787#discussion_r1751023423
X-GitHub-Login: ElvishJerricco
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

This doesn't seem like something we should be asserting. It's going to depend on the specific hardware, isn't it?
