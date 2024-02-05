From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Mon, 05 Feb 2024 08:23:50 +0000
Message-ID: <286176.rc1477811570@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477425121@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477425121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1477811570
X-GitHub-Login: nikstur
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

I have no idea what the separate issue is or could be. I understand that the generator should add the dependencies but clearly something is not working correctly. However, if I add these dependencies explicitly it works reproducibly.
