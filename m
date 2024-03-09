From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sat, 09 Mar 2024 02:46:46 +0000
Message-ID: <293058.rc1518463345@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515181037@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515181037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1518463345
X-GitHub-Login: PassiveLemon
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

Currently I just moved the patch from postFixup to patchPhase.

The wivrn module puts the json file at `/etc/static/xdg/openxr/1/` which does happen to have the same relative path to the nix store as if it were normally installed at `/home/user/.config/openxr/1/`. The path currently used in that CMakeList might serve a purpose on other distros, for example, in the [Gentoo EBuild](https://gitweb.gentoo.org/repo/proj/guru.git/tree/media-libs/wivrn/wivrn-0.11.ebuild) provided by the dev, the path is different to where it would be in NixOS:
```shell
src_install() {
	dosym /usr/share/openxr/1/openxr_wivrn.json /etc/openxr/1/active_runtime.json
}
```
So I believe we would still need to use a patch to fix the path.
