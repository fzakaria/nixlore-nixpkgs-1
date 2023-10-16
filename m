From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grow-partition: Resize partition online instead of in initrd
Date: Mon, 16 Oct 2023 19:54:42 +0000
Message-ID: <261449.rc1361201173@nixpkgs.nixlore.dev>
In-Reply-To: <261449.patch.80a578580fae@nixpkgs.nixlore.dev>
References: <261449@nixpkgs.nixlore.dev> <261449.patch.80a578580fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261449#discussion_r1361201173
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
> @@ -16,29 +16,22 @@ with lib;
> [...]
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        TimeoutSec = "infinity";
> +        SuccessExitStatus = "0 1";
> +      };
> +
> +      script = ''
> +        rootDevice="${config.fileSystems."/".device}"

I wonder if we should do like systemd does and use something like `stat --format="%t %T" /` to just get the major/minor device numbers of whatever is mounted on root, rather than pulling the device path from the nix configuration? Would have the added benefit of working with stuff like `device = "LABEL=foo";`.

Not really a big deal; just a thought I had.
