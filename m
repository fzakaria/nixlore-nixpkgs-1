From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: add support for Vulkan backend
Date: Thu, 15 Feb 2024 16:02:14 +0000
Message-ID: <287554.c1946403673@nixpkgs.nixlore.dev>
In-Reply-To: <287554@nixpkgs.nixlore.dev>
References: <287554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287554#issuecomment-1946403673
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd wait to land this until https://github.com/ggerganov/llama.cpp/pull/5311 lands, so that there aren't the awkward darwin checks.

More broadly speaking, Vulkan support is aiming to be the new "default" llama.cpp backend, superseding the opencl backend. (At least, that's what I understand from @0cc4m's PRs and comments.) If that comes to be, I expect the OpenCL backend to diminish and get relegated to a non-default state, and the Vulkan backend be promoted to default.

That moment hasn't arrived, but I'm looking forward to when it does. `llama.cpp`'s defaults should give users the fastest local AI possible, and the results from Vulkan are better than those from OpenCL.
