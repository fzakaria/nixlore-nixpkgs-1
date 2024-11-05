From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] d2vm: init at 0.2.0; sparsecat: init at 1.0.1
Date: Tue, 05 Nov 2024 16:06:33 +0000
Message-ID: <318861.rc1829624254@nixpkgs.nixlore.dev>
In-Reply-To: <318861.patch.bbc42f52083a@nixpkgs.nixlore.dev>
References: <318861@nixpkgs.nixlore.dev> <318861.patch.bbc42f52083a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318861#discussion_r1829624254
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2vm/package.nix b/pkgs/by-name/d2/d2vm/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace builder.go \
> +      --replace /usr/lib/syslinux/mbr/mbr.bin ${syslinux}/share/syslinux/mbr.bin

syslinux is not available for aarch64-linux. If you want this program to be available there (`arm64` is mentioned above) you need to get this file differently (maybe use a specific build of syslinux).
