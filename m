From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generic-extlinux-compatible: Add option to set extlinux.conf prompt value
Date: Wed, 12 Jun 2024 19:16:49 +0000
Message-ID: <271663.rc1636965702@nixpkgs.nixlore.dev>
In-Reply-To: <271663.patch.d11a690f6eaf@nixpkgs.nixlore.dev>
References: <271663@nixpkgs.nixlore.dev> <271663.patch.d11a690f6eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271663#discussion_r1636965702
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -70,6 +84,7 @@ in
>  
>    config = let
>      builderArgs = "-g ${toString cfg.configurationLimit} -t ${timeoutStr}"
> +      + lib.optionalString (!cfg.showPrompt) " -p"

```suggestion
      + lib.optionalString cfg.showPrompt " -p"
```
