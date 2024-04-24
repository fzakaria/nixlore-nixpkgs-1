From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: support `systemd-veritysetup-generator`
Date: Wed, 24 Apr 2024 07:41:30 +0000
Message-ID: <305999.rc1577430697@nixpkgs.nixlore.dev>
In-Reply-To: <305999.patch.84608bf5729c@nixpkgs.nixlore.dev>
References: <305999@nixpkgs.nixlore.dev> <305999.patch.84608bf5729c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305999#discussion_r1577430697
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -388,14 +420,19 @@ in {
> [...]
> +      ++ lib.optional (config.boot.resumeDevice != "") "resume=${config.boot.resumeDevice}"
>        # `systemd` mounts root in initrd as read-only unless "rw" is on the kernel command line.
> -      # For NixOS activation to succeed, we need to have root writable in initrd.
> -      ++ lib.optional (config.boot.initrd.systemd.root == "gpt-auto") "rw";
> +      # For NixOS activation to succeed, we need to have root writable in initrd. So unless root
> +      # is verity-protected (and thus read-only), where the user will have to take care of putting
> +      # overlay mounts in place, let's add "rw" to the kernel command line.
> +      ++ lib.optional (config.boot.initrd.systemd.root == "gpt-auto" && cfg.root != "verity") "rw";

Shouldn't the module system already enfore that this can't be both `gpt-auto` and `verity` because the option is an enum?
