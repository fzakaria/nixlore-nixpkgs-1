From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support: fix nix-prefetch-* on macOS
Date: Sun, 24 Nov 2024 21:49:10 +0000
Message-ID: <358685.rc1855547568@nixpkgs.nixlore.dev>
In-Reply-To: <358685.rc1855521474@nixpkgs.nixlore.dev>
References: <358685@nixpkgs.nixlore.dev> <358685.rc1855521474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358685#discussion_r1855547568
X-GitHub-Login: jdelStrother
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

This actually used to use --tmpdir over 10 years ago, but was changed to use TMPDIR in https://github.com/NixOS/nixpkgs/commit/5e7a1cf955e43e1fa3c1c157c0d6961e1bcf9801.

It does look like my /usr/bin/mktemp does support --tmpdir on macOS 15.1.1, but I'm not sure how far back that goes. I could add coreutils to all the prefetch scripts to try & make sure we've always got a usable `mktemp --tempdir` ..?
