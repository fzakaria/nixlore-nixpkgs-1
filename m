From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Mon, 30 Jun 2025 20:22:20 +0000
Message-ID: <421233.rc2175827957@nixpkgs.nixlore.dev>
In-Reply-To: <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2175827957
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -0,0 +1,121 @@
> [...]
> +        capture_output=True,
> +    )
> +    if ret.returncode != 0:
> +        raise MachineError(f"OCR failed with exit code {ret.returncode}")
> +    return ret.stdout.decode("utf-8")
> +
> +
> +def _preprocess_screenshot(screenshot_path: str, negate: bool = False) -> str:

Would using `pathlib.Path` make this clearer ?

```suggestion
def _preprocess_screenshot(screenshot_path: Path, negate: bool = False) -> Path:
```
