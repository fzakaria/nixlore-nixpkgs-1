From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sat, 16 Mar 2024 21:37:48 +0000
Message-ID: <293058.rc1527281753@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515181037@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515181037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527281753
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

I've attempted to place the `active_runtime.json` under `/etc/openxr/1/active_runtime.json` and `/etc/xdg/openxr/1/active_runtime.json` but it was never found. It was, however, found at `~/.config/openxr/1/active_runtime.json`.

I believe this is because of the steam Pressure Vessel filesystem but I'm not quite sure how to resolve it.
