From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Tue, 21 Jan 2025 15:16:46 +0000
Message-ID: <375551.rc1923914522@nixpkgs.nixlore.dev>
In-Reply-To: <375551.patch.2c5cf237ffc3@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.patch.2c5cf237ffc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1923914522
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hcloud-image.nix b/nixos/modules/virtualisation/hcloud-image.nix
> @@ -0,0 +1,34 @@
> [...]
> +    ../image/file-options.nix
> +  ];
> +
> +  config.system.nixos.tags = [ "hcloud" ];
> +  config.system.build.image = config.system.build.hcloudImage;
> +  config.image.extension = "raw";
> +
> +  config.system.build.hcloudImage = import ../../lib/make-disk-image.nix {

What's the benefit of adding yet another attribute here? I think config.system.build.image should be enough?

The reason other modules have non-generically named attributes aas well is that those were added before config.system.build.image was a thing.
