From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sat, 09 Mar 2024 22:40:20 +0000
Message-ID: <293058.rc1518675734@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515181037@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515181037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1518675734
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

I just tested it by removing the relative paths entirely so its just a store path and it actually appears to work fine. Not sure if that is intentional however
