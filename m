From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 21:13:46 +0000
Message-ID: <385636.c2692910836@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#issuecomment-2692910836
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao @GaetanLepage got it down to this:
```
0          third_party/boost
46M     third_party/librealcugan_ncnn_vulkan
480K    third_party/librealesrgan_ncnn_vulkan
475M   third_party/librife_ncnn_vulkan
0          third_party/ncnn
0          third_party/spdlog
```
- Re the sizes of those submodules, they embed ML models in binary format, not sure we can avoid providing those (?)
- GCC seems to work fine - no compilation errors and the program seems to be working as intended.
- I'm curious about this -> `git reset --hard HEAD` <- grabbed this from other derivations ,it seems I cannot update/init submodules if I don't reset the repo first (?)

Would not caching this on Hydra help? Compilation time was around 20seconds on a 8C Zen2 processor.
