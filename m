From: "Gaulent" <Gaulent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Thu, 10 Dec 2026 15:00:21 +0000
Message-ID: <568903.c7590252856@nixpkgs.nixlore.dev>
In-Reply-To: <568903@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#issuecomment-7590252856
X-GitHub-Login: Gaulent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working on my own package for this before I found this PR, so I just wanted to share something I noticed: there's no need to pull in the full `tesseract` package. Subtitle Edit downloads its own language models on demand (into `~/.config/Subtitle Edit/Tesseract/tessdata`) and always calls tesseract with `--tessdata-dir` pointing there, so it never uses the language data from nixpkgs. Right now this adds about 1 GiB to the closure that is never used.

You can drop the language data like this:

```nix
makeWrapperArgs = [
  "--prefix PATH : ${
    lib.makeBinPath [
      ffmpeg
      # Subtitle Edit downloads its own tessdata and passes --tessdata-dir,
      # so only the binary is needed (saves ~1 GiB of language data)
      (tesseract.override { enableLanguages = [ ]; })
    ]
  }"
];
```

I tested it with an exported Blu-ray `.sup`: Tesseract is detected, the language model is downloaded from within the app, and OCR works fine.

Upstream reference: https://github.com/SubtitleEdit/subtitleedit/blob/v5.4.0/src/ui/Features/Ocr/Engines/TesseractOcr.cs
