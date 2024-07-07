From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] espeak-ng: Pick mbrola voices from XDG_DATA_DIRS
Date: Sun, 07 Jul 2024 12:18:37 +0000
Message-ID: <325124.rc1667681963@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124#discussion_r1667681963
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mbrola.nix b/nixos/modules/programs/mbrola.nix
> @@ -0,0 +1,30 @@
> [...]
> +  options.programs.mbrola = {
> +    enable = lib.mkEnableOption "linking mbrola speech synthesizer voices installed through [](#opt-environment.systemPackages)";
> +
> +    installDefaultVoices = lib.mkOption {
> +      description = "Whether to install default mbrola voices";
> +      type = lib.types.bool;
> +      default = cfg.enable;
> +      defaultText = "config.mbrola.voices.enable";

```suggestion
      defaultText = "config.programs.mbrola.enable";
```
