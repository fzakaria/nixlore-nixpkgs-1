From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Tue, 16 Jul 2024 18:35:54 +0000
Message-ID: <323866.rc1679886615@nixpkgs.nixlore.dev>
In-Reply-To: <323866.rc1666215789@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev> <323866.rc1666215789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#discussion_r1679886615
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg/package.nix b/pkgs/by-name/vc/vcpkg/package.nix
> @@ -16,27 +16,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +  postPatch = ''
> +    substituteInPlace scripts/toolchains/linux.cmake \
> +      --replace-fail "aarch64-linux-gnu-as"  "aarch64-unknown-linux-gnu-as" \
> +      --replace-fail "aarch64-linux-gnu-gcc" "aarch64-unknown-linux-gnu-gcc" \
> +      --replace-fail "aarch64-linux-gnu-g++" "aarch64-unknown-linux-gnu-g++" \
> +      --replace-fail "arm-linux-gnueabihf-as"  "armv7l-unknown-linux-gnueabihf-as" \
> +      --replace-fail "arm-linux-gnueabihf-gcc" "armv7l-unknown-linux-gnueabihf-gcc" \
> +      --replace-fail "arm-linux-gnueabihf-g++" "armv7l-unknown-linux-gnueabihf-g++"

While the binary names might not be nixpkgs-only, I believe they differ from most distros. Ubuntu at least uses the ones specified upstream. I think we should leave them be.
