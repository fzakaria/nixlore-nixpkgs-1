From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Some cuda libraries do not work without extra LD_LIBRARY_PATH
Date: Sat, 21 Dec 2024 19:51:53 +0000
Message-ID: <366109.c2558221061@nixpkgs.nixlore.dev>
In-Reply-To: <366109@nixpkgs.nixlore.dev>
References: <366109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366109#issuecomment-2558221061
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the details @sliedes. I observe the same thing. I'd like to understand why nvidia-container-toolkit cdi generate is not adding `libcuda.so` to the mount list.

In the meantime, although not ideal, you can use https://search.nixos.org/options?channel=24.11&show=hardware.nvidia-container-toolkit.mounts&from=0&size=50&sort=relevance&type=packages&query=nvidia-container-toolkit.

Let me know if you have any issues using `hardware.nvidia-container-toolkit.mounts` directly.

Note that the fact that `libcuda.so` is not available within the container does not impact other images such as `ollama/ollama` (`docker run --rm -it --device=nvidia.com/gpu=all ollama/ollama`) that is able to detect available GPU's and use them successfully. This probably has to do with the way the containerized application tries to discover GPU's or access libcuda; and this is in fact impacting escriptorium.
