From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: vendor subprojects locally
Date: Sun, 26 May 2024 08:25:09 +0000
Message-ID: <314270.rc1615129741@nixpkgs.nixlore.dev>
In-Reply-To: <314270.rc1614825618@nixpkgs.nixlore.dev>
References: <314270@nixpkgs.nixlore.dev> <314270.rc1614825618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314270#discussion_r1615129741
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -57,9 +58,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-7PVTf+q5JkG5nXSC9VHyGV06W9NKzvnVK/v/NTpgc5c=";
> +    hash = "sha256-PY/I4qCQj6Q0n8iFzQSHMGimMk0T6o8QAzUGQjF70YI=";
> +    nativeBuildInputs = [ cacert git meson ];
> +    postFetch = ''
> +      (
> +        cd "$out"
> +        for prj in subprojects/*.wrap; do

In FODs it's important to ensure we depend on the behaviour of fetcher programs as little as possible, because an update to e.g. Meson that changes how it lays things out would break hashes.  So it's best to do as much ourselves as possible.
