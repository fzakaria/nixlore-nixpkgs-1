From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 07:49:41 +0000
Message-ID: <305999.rc1577441747@nixpkgs.nixlore.dev>
In-Reply-To: <305999.patch.84608bf5729c@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.patch.84608bf5729c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577441747
X-GitHub-Login: nikstur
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

I don't think this is correct. The `systemd-veritysetup-generator` only creates oneshot units that call `systemd-veritysetup`. It doesn't itself create any mount units. Only `systemd-gpt-auto-generator` or `systemd-fstab-generator` do that. You should be able to use the `veritysetup-generator` while still providing your own mount configs.
