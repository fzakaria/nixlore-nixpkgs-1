From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: fix nix-prefetch-* on macOS
Date: Sun, 24 Nov 2024 19:44:58 +0000
Message-ID: <358685.rc1855521474@nixpkgs.nixlore.dev>
In-Reply-To: <358685.patch.6cb8c5ec01db@nixpkgs.nixlore.dev>
References: <358685@nixpkgs.nixlore.dev> <358685.patch.6cb8c5ec01db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358685#discussion_r1855521474
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/nix-prefetch-docker b/pkgs/build-support/docker/nix-prefetch-docker
> @@ -121,7 +121,7 @@ fi
>  
>  sourceUrl="docker://$imageName@$imageDigest"
>  
> -tmpPath="$(mktemp -d "${TMPDIR:-/tmp}/skopeo-copy-tmp-XXXXXXXX")"
> +tmpPath="$(mktemp -d "$(realpath "${TMPDIR:-/tmp}/skopeo-copy-tmp-XXXXXXXX")")"

How about:
```suggestion
tmpPath="$(realpath "$(mktemp -d --tmpdir skopeo-copy-tmp-XXXXXXXX)")"
```
and analoguously for all the others?
