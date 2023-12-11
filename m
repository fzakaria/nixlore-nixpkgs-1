From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: use absolute binary paths instead of relative paths
Date: Mon, 11 Dec 2023 10:28:27 +0000
Message-ID: <270444.rc1422263990@nixpkgs.nixlore.dev>
In-Reply-To: <270444.patch.68221c35ff10@nixpkgs.nixlore.dev>
References: <270444@nixpkgs.nixlore.dev> <270444.patch.68221c35ff10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270444#discussion_r1422263990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -294,10 +296,13 @@ in rec {
> [...]
>      preConfigure =''
> -      substituteInPlace src/common/module.c --replace "/sbin/modinfo"  "modinfo"
> -      substituteInPlace src/common/module.c --replace "/sbin/modprobe" "modprobe"
> -      substituteInPlace src/common/module.c --replace "/bin/grep" "grep"
> +      substituteInPlace src/common/module.c --replace "char command[128];" "char command[256];" \
> +                                            --replace "/sbin/modinfo"  "${kmod}/bin/modinfo" \
> +                                            --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
> +                                            --replace "/bin/grep" "${gnugrep}/bin/grep"

```suggestion
      substituteInPlace src/common/module.c \
        --replace "char command[128];" "char command[256];" \
        --replace "/sbin/modinfo"  "${kmod}/bin/modinfo" \
        --replace "/sbin/modprobe" "${kmod}/bin/modprobe" \
        --replace "/bin/grep" "${gnugrep}/bin/grep"
```
