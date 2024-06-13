From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 11:52:45 +0000
Message-ID: <319053.rc1638077604@nixpkgs.nixlore.dev>
In-Reply-To: <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1638077604
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    mkdir -p rapidocr_onnxruntime/models
> +    # Flatten the structure so that all models are placed in the same directory
> +    find ${models} -name "*.onnx" -exec ln -st rapidocr_onnxruntime/models {} +
> +
> +    # Magic patch from upstream - what does this even do??
> +    echo "from .rapidocr_onnxruntime.main import RapidOCR, VisRes" > __init__.py
> +  '';

Could you move `postPatch` after `patches`?
