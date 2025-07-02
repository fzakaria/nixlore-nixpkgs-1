From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] test-driver: Parallelize OCR
Date: Wed, 02 Jul 2025 10:27:59 +0000
Message-ID: <421233.rc2179703291@nixpkgs.nixlore.dev>
In-Reply-To: <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
References: <421233@nixpkgs.nixlore.dev> <421233.patch.26bcb57f3c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421233#discussion_r2179703291
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/machine/ocr.py b/nixos/lib/test-driver/src/test_driver/machine/ocr.py
> @@ -0,0 +1,122 @@
> [...]
> +        raise MachineError("OCR requested but `tesseract` is not available")
> +
> +    # Tesseract runs parallel on up to 4 cores.
> +    # Docs suggest to run it with OMP_THREAD_LIMIT=1 for hundreds of parallel
> +    # runs. Our average test run is somewhere inbetween.
> +    # https://github.com/tesseract-ocr/tesseract/issues/3109
> +    processes = max(1, int(os.process_cpu_count() / 4))
> +    with multiprocessing.Pool(processes=processes) as pool:

Maybe we should use `concurrent.futures` to parallelize -- as far as I recall, that interface is considered more high-level than `multiprocessing`.

However, I'm also wondering if using multiprocessing for parallelization (i.e., starting a separate Python process for each parallel run) is really necessary here.  Those Python processes won't do much more than invoking `tesseract` or `magick` with the `subprocess` module.  I guess Python threads are much more lightweight, and the GIL is not a problem for Python code that just waits for other processes to finish.

One might even consider to not use Python parallelization at all and instead invoke those programs with `subprocess.Popen` one by one, then `.join` them.
