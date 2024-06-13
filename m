From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 09:01:24 +0000
Message-ID: <319053.rc1637855878@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1637813208@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1637813208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637855878
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    onnxruntime
> +  ];
> +
> +  # Don't use vendored OpenCV
> +  pythonRemoveDeps = [ "opencv-python" ];
> +
> +  # FIXME: Why isn't this working???
> +  #pythonImportsCheck = [ "rapidocr_onnxruntime" ];

> Regarding `__init__.py`, we need to add the following command to `postPatch`.
> 
> ```
> echo "from .rapidocr_onnxruntime.main import RapidOCR, VisRes" > rapidocr_onnxruntime/__init__.py
> ```
> 
> https://github.com/RapidAI/RapidOCR/blob/02829ef986bc2a5c4f33e9c45c9267bcf2d07a1d/.github/workflows/gen_whl_to_pypi_rapidocr_ort.yml#L86-L87

Why god why are they doing that ?!
