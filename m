From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Wed, 12 Jun 2024 06:39:47 +0000
Message-ID: <319053.rc1635893336@nixpkgs.nixlore.dev>
In-Reply-To: <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.patch.9e732be6c84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1635893336
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "RapidAI";
> +    repo = "RapidOCR";
> +    rev = "v${version}";
> +    hash = "sha256-8h4DFhnI9imr+bYQZdlrl8UKUdpwnGK+SGxLXSMmcag=";
> +  };
> +in
> +python3.pkgs.buildPythonPackage {

I also think it needs a `pyImportCheck = [ "rapidocr_onnxruntime" ];`
