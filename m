From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix cuda support
Date: Fri, 05 Jul 2024 08:10:10 +0000
Message-ID: <324616.c2210406948@nixpkgs.nixlore.dev>
In-Reply-To: <324616@nixpkgs.nixlore.dev>
References: <324616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324616#issuecomment-2210406948
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still struggling to prepare a functioning test tbh

When I say "test" in reference to the gpu, I mean building ollama-{rocm, cuda} and then manually running `ollama serve` and `ollama run`, at least reading the logs to see if they say the gpu is detected and used, or even using radeontop or nvitop to confirm gpu usage. Of course, amd or nvidia hardware is required to test the corresponding rocm/cuda.

Unfortunately, I don't know of any way at the moment to automatically test for gpu utilization.

> My understanding was the derivation simply offloads the build to llama.cpp's cmake rules

Due to ollama's custom build scripts, cmake files, and c++ code on top of llama-cpp, it can be very finicky to build with gpu support. This has been an ongoing difficulty with ollama, so I'm quite cautious whenever touching anything related to rocm/cuda. Just updating the ollama version has broken the gpu builds a few times now. Thus why (manually) testing gpu usage is important.

> It's also only used for DSOs, so we can safely remove the static archives from there

I only added the static library because ollama-cuda didn't work without it. I'm fine with removing it as long as it actually works.

> Btw, the cuda stuff is successfully built with a fake `CUDA_LIB_DIR`: the variable is seemingly only (ab)used for https://github.com/ollama/ollama/blob/4d71c559b21ec9207a328b824ce534bdbaf59f2d/llm/generate/gen_linux.sh#L188-L205 which we surely could make irrelevant (if it isn't yet)

I'm sure ollama is committing various warcrimes in its scripts, but what I care most about at this point is just keeping ollama working for users. Hopefully someone eventually creates the next ollama (and llama-cpp) with better code practices (maybe pure rust?), but until then I'm stuck with ollama's mess.

Just test that it works right, or have someone else test it (if there is a) next time, ok?
