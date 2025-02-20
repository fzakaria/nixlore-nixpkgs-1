From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.7 -> 0.5.11
Date: Thu, 20 Feb 2025 14:57:23 +0000
Message-ID: <383387.c2671748346@nixpkgs.nixlore.dev>
In-Reply-To: <383387@nixpkgs.nixlore.dev>
References: <383387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383387#issuecomment-2671748346
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debugging a little more, when I build with rocm acceleration, the cmake variable `AMDGPU_TARGETS` remains empty, so ggml-hip is not built. I'm guessing this is the culprit. So I am taking inspiration from how `whisper-cpp` sets `-DAMDGPU_TARGETS`, and it look like now the proper ggml libs are built. I have also mirrored this setup based on how `koboldcpp` has a `cudaArches` input to make ollama more overridable.

Can you try again with this update?
