From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.onnx2pytorch: init at 0.5.1
Date: Thu, 22 Aug 2024 03:29:12 +0000
Message-ID: <336354.rc1726186700@nixpkgs.nixlore.dev>
In-Reply-To: <336354.patch.0a93337ee9e3@nixpkgs.nixlore.dev>
References: <336354@nixpkgs.nixlore.dev> <336354.patch.0a93337ee9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336354#discussion_r1726186700
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx2pytorch/default.nix b/pkgs/development/python-modules/onnx2pytorch/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pythonImportsCheck = [ "onnx2pytorch" ];
> +
> +  pythonRelaxDeps = [ "torchvision" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    "test_loop_sum" # module 'numpy' has no attribute 'bool'

This package is not maintained, but does it actually work?
For example, this error comes from numpy 1.24, released over a year and a half ago, and it would be risky to disable it without a patch or similar.

https://numpy.org/doc/stable/release/1.24.0-notes.html#expired-deprecations
