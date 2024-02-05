From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Mon, 05 Feb 2024 15:31:10 +0000
Message-ID: <286176.rc1478440401@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477425121@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477425121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1478440401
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

@nikstur Can you show me something where it *doesn't* work consistently without these? I was actually testing something unrelated using this yesterday and it was perfectly fine without these.
