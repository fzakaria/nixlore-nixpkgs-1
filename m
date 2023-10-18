From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 22:28:48 +0000
Message-ID: <261857.rc1364628297@nixpkgs.nixlore.dev>
In-Reply-To: <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev> <261857.patch.9a6d8764bf98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#discussion_r1364628297
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -115,6 +115,20 @@ in
> [...]
> +      default = pkgs.runCommand "populateFirmware" {}
> +      ''
> +        mkdir firmware
> +        ${config.sdImage.populateFirmwareCommands}
> +        mkdir $out
> +        mv firmware/* $out/
> +      '';
> +    };

It's weirdly redundant to both have commands and a derivation for the firmware.

(Also the `default` here is missing a `defaultText`...)

`populateFirmwareCommands` is not typed, so already it's not being merged, I believe. So it's not like people would compose into it neatly.

We probably want to either:

 - Make `populateFirmwareCommands` always assume `pwd` is where files should go (thus we can use it in a subshell where we `cd` in the appropriate dir), and have `populateFirmwareScript` an output that is a `writeShellScript` holding the `populateFirmwareCommands`, even if a bit redundant.
 - Remove `populateFirmwareCommands` entirely and always rely on a `path`, and have the default `path` here be what previously `populateFirmwareCommands` held. In this case, we probably want to rename this `firmwarePartitionContents` or something along the line.
