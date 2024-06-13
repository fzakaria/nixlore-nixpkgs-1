From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.rapidocr-onnxruntime: init at 1.3.22
Date: Thu, 13 Jun 2024 08:36:22 +0000
Message-ID: <319053.rc1637818060@nixpkgs.nixlore.dev>
In-Reply-To: <319053.rc1637812152@nixpkgs.nixlore.dev>
References: <319053@nixpkgs.nixlore.dev> <319053.rc1637812152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319053#discussion_r1637818060
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "RapidAI";
> +    repo = "RapidOCR";
> +    rev = "v${version}";
> +    hash = "sha256-8h4DFhnI9imr+bYQZdlrl8UKUdpwnGK+SGxLXSMmcag=";
> +  };
> +
> +  models = fetchgit {

The outputs include a `models/` directory that contains all of them... :woman_shrugging: Like it or not, this is a very fat library.

EDIT: Hmmm... Upstream only includes three models in there — `ch_PP-OCRv4_det_infer.onnx`, `ch_PP-OCRv4_rec_infer.onnx`, and `ch_ppocr_mobile_v2.0_cls_infer.onnx`. Makes me wonder if we can get away with just those
