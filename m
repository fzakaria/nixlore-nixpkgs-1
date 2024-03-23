From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ollama and ollama-webui as NixOS modules
Date: Sat, 23 Mar 2024 15:07:45 +0000
Message-ID: <273556.c2016519893@nixpkgs.nixlore.dev>
In-Reply-To: <273556@nixpkgs.nixlore.dev>
References: <273556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273556#issuecomment-2016519893
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taoi11 you would want to use the Vulkan backend of llama.cpp for that or another cross-platform backend, but that's not currently supported in upstream ollama, and it is also not supported in nixpkgs.

@abysssol the best thing we can do in nixpkgs is allow passing different versions of `llama-cpp` into the ollama build again, so that we can pass in a version that is compiled with Vulkan support. It might also be possible to hack together a Vulkan `acceleartion` option before ollama officially supports it by doing somthing like this: https://github.com/ollama/ollama/issues/2396#issuecomment-1933594219, but 'puppeteering' their embedded llama.cpp build to do different things does not sound like fun to me.

---

What follows is a longer technical explanation.

Ollama supports producing an executable that supports acceleration through both the `cuda` and `ROCm` backend, as far as I know, still by linking two versions of llama-cpp at the same time. This means it can either run with one backend or the other, not both at the same time.

It would be possible with some, probably considerable, effort for llama-cpp to support something like this itself. Making it possible to compile one binary that contains all of the selected acceleration backends, and then choosing or having it choose the appropriate backend at runtime and use it.

But as soon as you talk about a system with two different GPUs, you are probably talking about using them, (1) *at the same time* (2) *together* and that's something completely different.

Using two acceleration backends like that would be basically impossible to implement in ollama and terribly difficult in llama-cpp, because if you accelerate some part of the computation on one card, you now need have some way to pass the intermediary result to the other card, and that is a terribly annoying problem to solve when every backend uses a different API, because you would have to make those otherwise unrelated acceleration backends work similarly enough that they can share theses intermediary results through some internal API.

The way to go for mixed GPU setups is one backend that uses an API which supports different underlying hardware, because that way since all of the GPUs are programmed with the same API the intermediary results are compatible.

This is possible with the Vulkan backend, and it is actually implemented in llama.cpp.

The downside of using the Vulkan backend would be that, last time that I checked, it was significantly less performant than the Cuda or ROCm backends, and probably running across multiple GPUs is also less performant than if you had the same compute on a single GPU. So you have to read up, or measure and check for yourself, to see if it is even worth it to use both cards, and to make sure it's not broken because that's still a more exotic setup.
