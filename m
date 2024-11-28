From: "aboglioli" <aboglioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Thu, 28 Nov 2024 04:23:45 +0000
Message-ID: <359680.c2505236402@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2505236402
X-GitHub-Login: aboglioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add that the error after adding `~/.local/share/Steam/steamapps/common/SteamVR/bin/vrmonitor.sh %command%` launch setting (as stated [here in ALVR wiki](https://github.com/alvr-org/ALVR/wiki/Linux-Troubleshooting)) that I got is:
```
ERROR Encoder: cu->cuMemcpy2DAsync(&cpy, cuda_dev->stream) failed
ERROR Encoder:  -> CUDA_ERROR_INVALID_VALUE: invalid argument
ERROR Encoder: 
ERROR error in encoder thread: Failed to transfer Vulkan image to CUDA frame Generic error in an external library
```

If you **Force Software encoder** in *Video* settings, you can stream image.

It seems to be an error related to Nvidia drivers in my case. 
- Nvidia drivers: 560.35.03
- CUDA: 12.6.
- Kernel: 6.11.10
