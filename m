From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug(wyoming-faster-whisper): ValueError: This CTranslate2 package was not compiled with CUDA support
Date: Wed, 28 May 2025 10:49:17 +0000
Message-ID: <363601.c2915861792@nixpkgs.nixlore.dev>
In-Reply-To: <363601@nixpkgs.nixlore.dev>
References: <363601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363601#issuecomment-2915861792
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, you can use this overlay to enable CUDA and CuDNN for ctranslate2. `wyoming-faster-whisper` works with this applied:

```nix
nixpkgs.overlays = [
  (self: super: {
    ctranslate2 = super.ctranslate2.override {
      withCUDA = true;
      withCuDNN = true;
    };
  })
];
```
