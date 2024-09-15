From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deviceTree.applyOverlays: rewrite in Python/libfdt
Date: Sun, 15 Sep 2024 03:46:11 +0000
Message-ID: <341883.rc1759957789@nixpkgs.nixlore.dev>
In-Reply-To: <341883.rc1759834281@nixpkgs.nixlore.dev>
References: <341883@nixpkgs.nixlore.dev> <341883.rc1759834281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341883#discussion_r1759957789
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/device-tree/default.nix b/pkgs/os-specific/linux/device-tree/default.nix
> @@ -26,41 +26,11 @@
> [...]
> -          echo "ok"
> -          rm "$dtb.in"
> -        fi
> -        '')}
> -
> -      done
> +    nativeBuildInputs = [
> +      (python3.withPackages(ps: [ps.libfdt]))

Applied, thanks
