From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 7zz: add setup hook script to unpack DMG files
Date: Thu, 29 Feb 2024 07:57:25 +0000
Message-ID: <289900.rc1507156201@nixpkgs.nixlore.dev>
In-Reply-To: <289900.rc1499901426@nixpkgs.nixlore.dev>
References: <289900@nixpkgs.nixlore.dev> <289900.rc1499901426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289900#discussion_r1507156201
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/undmg/setup-hook.sh b/pkgs/tools/archivers/undmg/setup-hook.sh
> @@ -1,5 +1,25 @@
> [...]
> +        "APFS")
> +            mnt=$(mktemp -d -t ci-XXXXXXXXXX)
> +            function finish {
> +                echo "Unmounting $mnt and detaching $curSrc"
> +                /usr/bin/hdiutil detach $mnt -force
> +                rm -rf $mnt
> +            }
> +            trap finish EXIT

With the latest changes to this PR this is no longer relevant.
