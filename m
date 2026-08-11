From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: OCR tesseract race condition
Date: Tue, 11 Aug 2026 11:08:45 +0000
Message-ID: <302965.c5252351922@nixpkgs.nixlore.dev>
In-Reply-To: <302965@nixpkgs.nixlore.dev>
References: <302965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302965#issuecomment-5252351922
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated the current test driver behaviour further while preparing #551321.

This does not appear to be a race condition. The original problem has two separate layers: a NixOS test-driver timeout defect and pathological Tesseract performance for a particular processed screenshot.

The current OCR helper runs Tesseract on the raw 1024x768 screenshot and creates positive and negative preprocessed variants in parallel. Both preprocessed variants are resampled from density 72 to 300, producing 4267x3200 images.

In `archi`s case, the raw and positive variants complete normally. The negative variant triggers the pathological Tesseract behaviour with PSM 11.

screenshot - negative variant
https://github.com/user-attachments/assets/931015b0-12dc-42bb-b4ba-b6f8de2d1893

The linked ofborg run did not avoid the slowdown. Its log reports:
```text
(finished: waiting for Welcome to Archi to appear on screen, in 3546.32 seconds)
```
The full test took 3566.06 seconds. It waited almost 59 minutes and passed only because Tesseract eventually returned and recognized the requested text.

Before #551321, the current `wait_for_text` timeout was checked only between OCR attempts. It did not bound screenshot preprocessing, Tesseract subprocesses or OCR future waits. An individual OCR attempt could therefore exceed the 900 second timeout without bound. The PR fixes the nixpkgs-side defect by treating the selected `wait_for_text` timeout as a shared deadline. The remaining budget is passed to preprocessing, Tesseract subprocesses and OCR future waits.

In the real reproduction, a 20-second OCR timeout returned after 20.037 seconds with result lengths `[272, 231, 0]`: the raw and positive variants completed, while the pathological negative variant timed out. This bounds the OCR operation but does not fix Tesseract's PSM 11 performance. That underlying behaviour is being tracked in https://github.com/tesseract-ocr/tesseract/issues/4430.
