From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 11:54:24 +0000
Message-ID: <319053.rc1638079499@nixpkgs.nixlore.dev>
In-Reply-To: <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1638079499
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    mv rapidocr_onnxruntime_t rapidocr_onnxruntime
> +  '';
> +
> +  # Revert the above hack
> +  postBuild = ''
> +    mv rapidocr_onnxruntime rapidocr_onnxruntime_t
> +    mv rapidocr_onnxruntime_t/* .
> +  '';

These are related to the build phase, so it is preferred to be near `nativeBuildInputs` or `build-system`.
