From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deviceTree.applyOverlays: rewrite in Python/libfdt
Date: Sat, 14 Sep 2024 21:42:05 +0000
Message-ID: <341883.rc1759834281@nixpkgs.nixlore.dev>
In-Reply-To: <341883.patch.5567f3ace542@nixpkgs.nixlore.dev>
References: <341883@nixpkgs.nixlore.dev> <341883.patch.5567f3ace542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341883#discussion_r1759834281
X-GitHub-Login: Artturin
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

```suggestion
      (python3.pythonOnBuildForHost.withPackages(ps: [ps.libfdt]))
```

For cross
