From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 19:45:31 +0000
Message-ID: <333923.rc1759798559@nixpkgs.nixlore.dev>
In-Reply-To: <333923.rc1759769003@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.rc1759769003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759798559
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -143,6 +148,10 @@ stdenv.mkDerivation (finalAttrs: {
>        sha256 = "sha256-oC+bRjEHixv1QEFO9XAm4HHOwoiT+NkhknKGPydnZ5E=";
>        revert = true;
>      })
> +
> +    # qemu defined a crc32c function which clashes with one in libblkid when
> +    # building statically
> +    ./static_build_crc32c_duplicate_definition.patch

At the very least, this patch should be a `lib.lists.optional` conditional that checks for the static build. There's no need to enable this on every QEMU build.
