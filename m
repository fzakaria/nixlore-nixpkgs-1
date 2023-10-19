From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Thu, 19 Oct 2023 09:38:39 +0000
Message-ID: <261857.rc1365217259@nixpkgs.nixlore.dev>
In-Reply-To: <261857.rc1364628297@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev> <261857.rc1364628297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#discussion_r1365217259
X-GitHub-Login: sorki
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

I've opted for the second option and it pans out nicely I think.
