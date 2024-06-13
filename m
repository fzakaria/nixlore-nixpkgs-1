From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 08:42:00 +0000
Message-ID: <319053.rc1637826481@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1637813208@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1637813208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637826481
X-GitHub-Login: natsukium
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

This is a blocker.
```shell
$ nix-shell -p 'python311.withPackages (ps: with ps; [rapidocr-onnxruntime])' -I nixpkgs=. --run 'python -c "import rapidocr_onnxruntime"'

Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'rapidocr_onnxruntime'
```
