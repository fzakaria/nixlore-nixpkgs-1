From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Wed, 12 Jun 2024 09:30:14 +0000
Message-ID: <319053.rc1636132096@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1636106752@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1636106752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1636132096
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  patches = [ ./setup-py-patch.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace requirements_ort.txt --replace-fail "opencv_python" "opencv"
> +    mv setup_onnxruntime.py setup.py
> +  '';
> +
> +  pyImportCheck = [ "rapidocr_onnxruntime" ];

Oh my bad. Sorry for the misleading information.
