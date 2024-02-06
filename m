From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/filesystems: init overlayfs
Date: Tue, 06 Feb 2024 21:45:14 +0000
Message-ID: <286176.rc1480575635@nixpkgs.nixlore.dev>
In-Reply-To: <286176.rc1477425121@nixpkgs.nixlore.dev>
References: <286176@nixpkgs.nixlore.dev> <286176.rc1477425121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286176#discussion_r1480575635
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

If you remove these lines and run the test a few times with `--check` you will see that it fails every now and then. It doesn't fail reproducibly every time though. Maybe my kerne (or some other detail of my machine)l is influencing it but then again it *works* reproducibly when I add the explicit `wantedBy`. I don't know why though and it doesn't make any sense to me.

The `before` doesn't seem to be necessary though.
