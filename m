From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Wed, 12 Jun 2024 06:20:12 +0000
Message-ID: <319053.rc1635874751@nixpkgs.nixlore.dev>
In-Reply-To: <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1635874751
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +python3.pkgs.buildPythonPackage {
> +  pname = "rapidocr-onnxruntime";
> +  inherit version src;
> +  pyproject = true;
> +
> +  build-system = with python3.pkgs; [ setuptools ];
> +
> +  dependencies = with python3.pkgs; [

Inherit those dependencies from top level parameters, not from `python3.pkgs`
