From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/virtualisation: add shared options, merge various diskSize options
Date: Sun, 29 Sep 2024 15:01:38 +0000
Message-ID: <341058.rc1780065308@nixpkgs.nixlore.dev>
In-Reply-To: <341058.rc1773041638@nixpkgs.nixlore.dev>
References: <341058@nixpkgs.nixlore.dev> <341058.rc1773041638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341058#discussion_r1780065308
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualisation-options.nix b/nixos/modules/virtualisation/virtualisation-options.nix
> @@ -0,0 +1,61 @@
> [...]
> +{
> +  diskSize =
> +    { lib, config, ... }:
> +    let
> +      t = lib.types;
> +    in
> +    {
> +      inherit _file key;

The idea was to keep generic options separate from the platform/provider specific images. Doesn't need to be one file, did disk-size-option.nix for now. Could be a sub directory once there's more options
