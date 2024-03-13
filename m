From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 13 Mar 2024 21:28:44 +0000
Message-ID: <293058.rc1523939506@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515181037@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515181037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1523939506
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

I just discovered that this config file is installed at 2 places, `/etc/static/xdg/openxr/1/` and `/etc/xdg/openxr/1/`. The second is just a symlink to the first. I'll set the path to be relative from the second one but if you think otherwise, let me know.
