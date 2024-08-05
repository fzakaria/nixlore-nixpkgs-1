From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Mon, 05 Aug 2024 18:50:20 +0000
Message-ID: <308097.c2269697400@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2269697400
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this PR today. Found two things wrong:
* ALVR dashboard wouldn't launch because a few X / OpenGL related things were missing. Added them.
* We seemingly weren't building the "streamer" (SteamVR driver) part. Hackily added that to the derivation.

You can find my branch with these fixes [here](https://github.com/jopejoe1/nixpkgs/compare/alvr-src...justinas:nixpkgs:alvr), feel free to pull them in.

At this point, I am able to stream to the headset, albeit only using software encoding. NVENC crashes with the following:

```
21:47:49.921119925 ERROR Encoder: cu->cuMemcpy2DAsync(&cpy, cuda_dev->stream) failed
21:47:49.921504605 ERROR Encoder:  -> CUDA_ERROR_INVALID_VALUE: invalid argument
21:47:49.921578803 ERROR Encoder: 
21:47:50.198207015 ERROR error in encoder thread: Failed to transfer Vulkan image to CUDA frame Generic error in an external library
```
