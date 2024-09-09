From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Mon, 09 Sep 2024 17:07:28 +0000
Message-ID: <322400.c2338636655@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2338636655
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @leoperegrino!

> `nvidia-container-toolkit-cdi-generator.service giving level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to initialize NVML: ERROR_LIBRARY_NOT_FOUND"`

Maybe you forgot to add `nvidia` to `services.xserver.videoDrivers = ["nvidia"];`? I think we should probably do this automatically when you enable `hardware.nvidia-container-toolkit`.

> Error response from daemon: CDI device injection failed: unresolvable CDI devices nvidia.com/gpu=all


This was probably related to the previous error. If the `nvidia-container-toolkit cdi generate` command fails, the file `/var/run/cdi/nvidia-container-toolkit.json` will be empty, so that when you do `docker|podman run --device nvidia.com/gpu=all`, this is not found and causes this "unresolvable CDI devices" error.
