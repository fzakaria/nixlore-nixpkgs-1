From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 2.11.0 -> 2.11.3
Date: Sat, 04 May 2024 15:33:29 +0000
Message-ID: <309042.rc1590006983@nixpkgs.nixlore.dev>
In-Reply-To: <309042.patch.b413c925a0fd@nixpkgs.nixlore.dev>
References: <309042@nixpkgs.nixlore.dev> <309042.patch.b413c925a0fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309042#discussion_r1590006983
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
> @@ -118,6 +120,8 @@ stdenv'.mkDerivation (finalAttrs: {
>  
>    cmakeFlags = [
>      (lib.cmakeOptionType "filepath" "CMAKE_INSTALL_SYSCONFDIR" "${placeholder "out"}/etc")
> +    (lib.cmakeOptionType "filepath" "CUSTOM_PCI_IDS_PATH" "${hwdata}/share/hwdata/pci.ids")
> +    (lib.cmakeOptionType "filepath" "CUSTOM_AMDGPU_IDS_PATH" "${libdrm}/share/libdrm/amdgpu.ids")

(!stdenv.isDarwin) or stdenv.isLinux check... probably just move into a lib.optionals array
