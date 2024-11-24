From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: fix nix-prefetch-* on macOS
Date: Sun, 24 Nov 2024 22:30:19 +0000
Message-ID: <358685.rc1855558236@nixpkgs.nixlore.dev>
In-Reply-To: <358685.rc1855521474@nixpkgs.nixlore.dev>
References: <358685@nixpkgs.nixlore.dev> <358685.rc1855521474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358685#discussion_r1855558236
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

Ah, I knew I kept my trusty 10.12 VM around for something:

![Screenshot of macOS 10.12 confirming that its `mktemp` doesn’t support `--tmpdir`.](https://github.com/user-attachments/assets/237df9f4-aaed-4974-a7ad-064a2a472b32)

So this would be fine as‐is for 25.05 I think but not for 24.11. However, yes, we probably ought to just add `coreutils` to the list of common dependencies in `pkgs/tools/package-management/nix-prefetch-scripts/default.nix`; all our other Bash scripts assume GNU coreutils anyway.
