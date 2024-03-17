From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 17 Mar 2024 17:42:23 +0000
Message-ID: <293058.rc1527569982@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515181037@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515181037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527569982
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

It turns out that OpenXR can use an absolute path to the runtime so the relative paths are not needed and can be removed entirely. I'll leave this review unresolved however as there is more going on.

I think all that's left to figure out is where to generate the `active_runtime.json` so it can be found by Steam
