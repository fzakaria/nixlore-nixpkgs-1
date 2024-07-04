From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: fix cuda support
Date: Thu, 04 Jul 2024 19:47:09 +0000
Message-ID: <324616.c2209500842@nixpkgs.nixlore.dev>
In-Reply-To: <324616@nixpkgs.nixlore.dev>
References: <324616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324616#issuecomment-2209500842
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

> Has ollama-cuda been tested and found to actually use the gpu?

I'm still struggling to prepare a functioning test tbh

> @SomeoneSerge Why was such a significant change made in https://github.com/NixOS/nixpkgs/pull/323056 to the ollama package without testing that cuda actually detects and uses the gpu? Such a change seems like it should have been a separate pull request anyway.

Hi! The PR in question was trying to remove some cuda-related anti-patterns in bulk, sorry I broke ollam for you.

My understanding was the derivation simply offloads the build to llama.cpp's cmake rules, in which case simply having `cuda_nvcc` in `nativeBuildInputs` (which propagated a hook for cuda cmake stuff) and libraries in `buildInputs` would have been sufficient. I had verified the build doesn't fail and the logs mention something about cuda, but I didn't really look any deeper. My fault.
