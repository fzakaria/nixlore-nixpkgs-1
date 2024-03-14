From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Thu, 14 Mar 2024 07:47:54 +0000
Message-ID: <293058.rc1524376591@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515181037@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515181037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1524376591
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    "-DFETCHCONTENT_SOURCE_DIR_MONADO=${vendorMonado.src}"
> +    "-DWIVRN_USE_VAAPI=ON"
> +    "-DWIVRN_USE_X264=ON"
> +    "-DWIVRN_USE_NVENC=OFF"
> +  ];
> +
> +  postFixup = ''
> +    substituteInPlace $out/share/openxr/1/openxr_wivrn.json --replace "../../../" "../../../../.."

The OpenXR loader will process the json file and is described at https://github.com/KhronosGroup/OpenXR-SDK-Source/blob/main/specification/loader/runtime.adoc

The loader will search in xdg configuration directories, and only one active runtime can be configured at a given time. WiVRn package should own the json file, and I normally install it in `/usr/share/openxr/1/openxr_wivrn.json`, then a "configuration tool", which does not exist yet on Gentoo configures the symlink in `/etc/openxr/1/active_runtime.json` to point to the WiVRn one. Because this tool does not exist, the package install just creates it, this should be removed if we want to allow a user to install multiple runtimes and provide some mechanism to select the active one.

Since https://github.com/Meumeu/WiVRn/commit/9efe3852f4c6fc35e39bef6a40ef375145f1261b, the wivrn-server process will try to set itself as user default when a connection is established by creating the symlink to `WIVRN_INSTALL_PREFIX/share/openxr/1/openxr_wivrn.json`
