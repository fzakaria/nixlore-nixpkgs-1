From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Wed, 12 Jun 2024 10:11:29 +0000
Message-ID: <319053.rc1636192501@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1636105477@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1636105477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1636192501
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    onnxruntime
> +  ];
> +
> +  sourceRoot = "${src.name}/python";
> +  patches = [ ./setup-py-patch.patch ];
> +
> +  postPatch = ''
> +    substituteInPlace requirements_ort.txt --replace-fail "opencv_python" "opencv"

~~This assumes the package requirements to be at `requirements.txt`, right? That might nott work since the upstream file is at `requirements-ort.txt`, but I'll try anyway~~

Actually, it does work. I missed this section here on how it actually works:
> Keep in mind that while the examples above are done with requirements.txt, pythonRelaxDepsHook works by modifying the resulting wheel file, so it should work with any of the [existing hooks](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#setup-hooks). It indicates that pythonRelaxDepsHook has no effect on build time dependencies, such as in build-system. If a package requires incompatible build time dependencies, they should be removed in postPatch with substituteInPlace or something similar.
