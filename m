From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Mon, 05 Feb 2024 00:52:11 +0000
Message-ID: <286176.rc1477531836@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477425121@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477425121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477531836
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/overlayfs.nix b/nixos/modules/tasks/filesystems/overlayfs.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +          lowerdir = map (s: prefix + s) config.overlay.lowerdir;
> +          upperdir = prefix + config.overlay.upperdir;
> +          workdir = prefix + config.overlay.workdir;
> +        in
> +        [
> +          "x-systemd.wanted-by=local-fs.target"
> +          "x-systemd.before=local-fs.target"

No, that's not right; or at least it shouldn't be. Any fstab line without `noauto` is automatically added to `local-fs.target` by `fstab-generator` in stage 2. And `fstab-generator` in initrd does similarly for `initrd-fs.target`. I'm confident these options shouldn't be there, and if they're not getting mounted, that's a separate issue we need to figure out.
