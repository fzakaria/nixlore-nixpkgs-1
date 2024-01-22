From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Mon, 22 Jan 2024 09:10:05 +0000
Message-ID: <270727.rc1461542842@nixpkgs.nixlore.dev>
In-Reply-To: <270727.rc1460325199@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.rc1460325199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1461542842
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/build-composefs-dump.py b/nixos/modules/system/etc/build-composefs-dump.py
> @@ -0,0 +1,207 @@
> [...]
> +                basename = os.path.basename(glob_source)
> +                glob_target = f"{target}/{basename}"
> +
> +                composefs_path = ComposefsPath(
> +                    attrs,
> +                    path=glob_target,
> +                    size=100,
> +                    filetype=FileType.symlink,

Oh wow, this is cursed D:
