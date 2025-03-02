From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.73 -> 4.0.8
Date: Sun, 02 Mar 2025 17:46:36 +0000
Message-ID: <380263.c2692833624@nixpkgs.nixlore.dev>
In-Reply-To: <380263@nixpkgs.nixlore.dev>
References: <380263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380263#issuecomment-2692833624
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380263`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- emscripten
- faust (faust2)
- faust2csound
- faust2firefox
- faust2jackrust
- faust2ladspa
- faust2lv2

  :white_check_mark: 13 packages built:

- binaryen
- pagefind
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun
- teleport (teleport_16)
- teleport.client (teleport_16.client)
- teleport_15
- teleport_15.client
- tinygo
- vlang

---

`emscripten` failing to build via nixpkgs-review on aarch64 darwin for me (and on x86_64 linux, going to work with the darwin logs for now), but I could build `emscripten` successfully after checking out this branch and running `nix-build -A emscripten`.

For some reason the logs are always unavailable after each run for the failed packages?
```
error: build log of '/nix/store/pw7g3yksw044kvmn9wc19g0yr43yk09m-emscripten-4.0.2.drv^*' is not available
error: build log of '/nix/store/h8zzinnhssbapk86mmjfdm0bc53m7qlb-emscripten-4.0.2' is not available
error: build log of '/nix/store/b40k9dr3abrq1pjiivgv1fnrvm8jc4h6-faust-2.77.3.drv^*' is not available
error: build log of '/nix/store/fsmw1l9rwbql4fhmd2h3554i4gcdl242-faust-2.77.3' is not available
error: build log of '/nix/store/xa38zgbl3kp8f1hw4vh77sznw8qmjclc-faust2csound-2.77.3.drv^*' is not available
error: build log of '/nix/store/lix98blnxdm2rndc439l2pa8amf8mrk8-faust2csound-2.77.3' is not available
error: build log of '/nix/store/4xz5l0gkm782vkj8pv3j62wsdkdc4chn-faust2firefox-2.77.3.drv^*' is not available
error: build log of '/nix/store/7ymjh08mm7xv4hhvy9dhzvgcsjvjaqb4-faust2firefox-2.77.3' is not available
error: build log of '/nix/store/b88cm6my4q28fgbr8ahdkic90vg1g0i2-faust2jackrust-2.77.3.drv^*' is not available
error: build log of '/nix/store/vxkp32b52p5rr9bsvxgw4f936f6bzv2g-faust2jackrust-2.77.3' is not available
error: build log of '/nix/store/k7zfvkn3bf0ahk3bq0hcswgxz2rzq8wf-faust2ladspa-2.77.3.drv^*' is not available
error: build log of '/nix/store/gx2hqhp41kkyvqi6whfgj8mxb8kzhynh-faust2ladspa-2.77.3' is not available
error: build log of '/nix/store/8jc1vlrqjyxih38bxzz4503i7khx2q58-faust2lv2-2.77.3.drv^*' is not available
error: build log of '/nix/store/g09d6mbz4z83gzjlq1g3ypc5sl40wppd-faust2lv2-2.77.3' is not available
```
