From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 09:15:11 +0000
Message-ID: <305999.rc1577566577@nixpkgs.nixlore.dev>
In-Reply-To: <305999.rc1577441747@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.rc1577441747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577566577
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -356,7 +380,15 @@ in {
> [...]
> +      }
> +      {
> +        assertion = cfg.root == "verity" -> cfg.verityRootHash != "";
> +        message = "The `verityRootHash` option must be set when `root` is set to `verity`.";
> +      }
> +      {
> +        assertion = cfg.root == "verity" -> !(builtins.hasAttr "/" config.fileSystems);
> +        message = "The `fileSystems.\"/\"` option should not be set when `root` is set to `verity`.";

I think that's not the case when using `roothash`. 

However, I'm more and more unsure about whether `roothash` is the thing to do, as it also requires a DDI. If we used `systemd.verity_root_data=, systemd.verity_root_hash=`, we could probably offer a universal interface that doesn't mount anything, see [this Matrix discussion](https://matrix.to/#/!DBFhtjpqmJNENpLDOv:nixos.org/$WfP271DEhtCF47-AzBuos4kitpTA8IeO9r1HMHkOHls?via=nixos.org&via=matrix.org&via=tchncs.de)
