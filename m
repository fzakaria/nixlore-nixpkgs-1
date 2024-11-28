From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/azure: move image-specific configs from azure-common to azure-image, fix console output
Date: Thu, 28 Nov 2024 22:27:22 +0000
Message-ID: <359365.rc1862729048@nixpkgs.nixlore.dev>
In-Reply-To: <359365.patch.538efe32631b@nixpkgs.nixlore.dev>
References: <359365@nixpkgs.nixlore.dev> <359365.patch.538efe32631b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359365#discussion_r1862729048
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-image.nix b/nixos/modules/virtualisation/azure-image.nix
> @@ -71,11 +79,38 @@ in
> [...]
> +        terminal_input --append serial
> +        terminal_output --append serial
> +      '';
> +    };
> +
> +    fileSystems = {
> +      "/" = {
> +        device = "/dev/disk/by-label/${cfg.label}";

Continue to use [`fileSystems.<name>.label`](https://search.nixos.org/options?channel=24.05&show=fileSystems.%3Cname%3E.label&from=0&size=50&sort=relevance&type=packages&query=filesystems+label) for simplicity?

Same below?

I think this might be a good idea because users to access the raw label string (e.g. `nixos`) via `config` without string-parsing. This in turn can be useful becayse `/dev/disk/by-lavel` does not exist everywhere; as it is not a kernel thing, but created by udev here:

https://github.com/systemd/systemd/blob/fed78576723218f57a91e35b68f7bd8e1ab34b6a/rules.d/60-persistent-storage.rules.in#L3
