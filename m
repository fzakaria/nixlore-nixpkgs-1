From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: init module
Date: Wed, 17 Apr 2024 16:45:15 +0000
Message-ID: <300682.rc1569152252@nixpkgs.nixlore.dev>
In-Reply-To: <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev> <300682.patch.6f7734435b07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682#discussion_r1569152252
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/hid-fanatecff.nix b/nixos/modules/hardware/hid-fanatecff.nix
> @@ -0,0 +1,34 @@
> [...]
> +  kernelPackages = config.boot.kernelPackages;
> +in {
> +  options.hardware.hid-fanatecff = {
> +    enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      example = true;
> +      description = lib.mdDoc ''

```suggestion
      description = ''
```

`lib.mdDoc` is deprecated and options descriptions are now in Markdown by default.
See https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L407
