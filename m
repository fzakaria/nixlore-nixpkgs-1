From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 15 Nov 2024 17:50:23 +0000
Message-ID: <354836.rc1844249129@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1843595223@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1843595223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1844249129
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archivebox.nix b/nixos/modules/services/web-apps/archivebox.nix
> @@ -0,0 +1,111 @@
> [...]
> +        User = "archivebox";
> +        Group = "archivebox";
> +        StateDirectory = "archivebox";
> +        Environment = lib.mapAttrsToList (k: v: "${k}=${v}") (
> +          lib.filterAttrs (_: v: v != null) cfg.settings
> +        );
> +
> +        ExecStartPre = "${lib.getExe cfg.package} install";

`install` sets up the basic configuration(finding binaries, mainly) and runs django migrations if an update has happened. It is safe to run every time, per the docs.
