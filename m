From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Mon, 30 Jun 2025 20:21:55 +0000
Message-ID: <421233.rc2175827379@nixpkgs.nixlore.dev>
In-Reply-To: <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2175827379
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -0,0 +1,121 @@
> [...]
> +def _run_tesseract(image: str) -> str:
> +    # tesseract --help-oem
> +    # OCR Engine modes (OEM):
> +    #  0|tesseract_only          Legacy engine only.
> +    #  1|lstm_only               Neural nets LSTM engine only.
> +    #  2|tesseract_lstm_combined Legacy + LSTM engines.
> +    #  3|default                 Default, based on what is available.
> +    ocr_engine_mode = 2

I don't think it is beneficial to introduce an Enum for a one-time use only.
