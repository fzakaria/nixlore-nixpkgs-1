From: "leoperegrino" <leoperegrino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Mon, 09 Sep 2024 16:13:51 +0000
Message-ID: <322400.c2338532417@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2338532417
X-GitHub-Login: leoperegrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre @leiserfg 
thank you for the hint! I was able to reproduce with `hardware.graphics` and `hardware.nvidia-container-toolkit` enabled using nixos unstable (`24.11.20240906.574d1ea (Vicuna)`).

Using `24.05` (`24.05.20240817.c42fcfb (Uakari)`) I had no success. I went through a bunch of different errors including:

- `nvidia-container-toolkit-cdi-generator.service` giving `level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND"`
- `docker compose` giving `Error response from daemon: CDI device injection failed: unresolvable CDI devices nvidia.com/gpu=all`

Didn't exactly tracked what was causing what but finally got it working in unstable and with `driver: cdi`.
