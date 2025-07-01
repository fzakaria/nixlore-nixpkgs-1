From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Tue, 01 Jul 2025 12:55:30 +0000
Message-ID: <421233.rc2177536975@nixpkgs.nixlore.dev>
In-Reply-To: <421233.rc2175811095@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.rc2175811095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2177536975
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -0,0 +1,121 @@
> [...]
> +    if shutil.which("tesseract") is None:
> +        raise MachineError("OCR requested but `tesseract` is not available")
> +
> +    # Tesseract runs parallel on up to 4 cores.
> +    # Docs suggest to run it with OMP_THREAD_LIMIT=1 for hundreds of parallel
> +    # runs. Our average test run is somewhere inbetween.
> +    # https://github.com/tesseract-ocr/tesseract/issues/3109
> +    processes = int(os.process_cpu_count() / 4)

i used `max(1, ...)` to achieve the result now.
