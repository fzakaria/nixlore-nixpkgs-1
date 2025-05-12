From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Run OCR tasks in parallel
Date: Mon, 12 May 2025 18:07:42 +0000
Message-ID: <406517.c2873507765@nixpkgs.nixlore.dev>
In-Reply-To: <406517@nixpkgs.nixlore.dev>
References: <406517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406517#issuecomment-2873507765
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw. the [manpage of tesseract](https://github.com/tesseract-ocr/tesseract/blob/main/doc/tesseract.1.asc) says this:

```
OMP_THREAD_LIMIT
If the tesseract executable was built with multithreading support, 
it will normally use four CPU cores for the OCR process. 
While this can be faster for a single image, it gives bad performance 
if the host computer provides less than four CPU cores or if OCR is 
made for many images. 
Only a single CPU core is used with OMP_THREAD_LIMIT=1.
```

If we were running sequentially but with openmp per-image parallelization, this might help us reduce the python app complexity increase and leave us with comparable performance. Or did you have bad results with that?
