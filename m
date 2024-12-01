From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/juicefs: init
Date: Sun, 01 Dec 2024 20:36:52 +0000
Message-ID: <355879.rc1865008080@nixpkgs.nixlore.dev>
In-Reply-To: <355879.patch.bdeaa25c1744@nixpkgs.nixlore.dev>
References: <355879@nixpkgs.nixlore.dev> <355879.patch.bdeaa25c1744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355879#discussion_r1865008080
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/juicefs.nix b/nixos/modules/services/network-filesystems/juicefs.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +  volumeOptions = lib.types.submodule {
> +    options = {
> +      # Basic options
> +      name = lib.mkOption {
> +        type = lib.types.str;
> +        description = "Name of the JuiceFS volume";
> +      };

```suggestion
  volumeOptions = lib.types.submodule ( {name, ...}: {
    options = {
      # Basic options
      name = lib.mkOption {
        type = lib.types.str;
        default = name;
        description = "Name of the JuiceFS volume";
      };
```

This way we don't need to specify the name twice.
