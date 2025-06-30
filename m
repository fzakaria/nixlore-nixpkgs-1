From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Mon, 30 Jun 2025 15:10:18 +0000
Message-ID: <421233.rc2175315294@nixpkgs.nixlore.dev>
In-Reply-To: <421233.rc2175275140@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.rc2175275140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2175315294
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -0,0 +1,110 @@
> [...]
> +import shutil
> +import subprocess
> +
> +from test_driver.errors import MachineError
> +
> +
> +def perform_ocr_on_screenshot(screenshot_path: str) -> str:
> +    return perform_ocr_variants_on_screenshot(screenshot_path, False)[0]

i didn't like how the caller on the Machine side has to know that in the single-variant mode (second parameter being `False`) has to know that there is a list with only one item. this way these semantics are placed on the layer of software that implements this.

however, of course we can remove it, i am not super attached to this.
