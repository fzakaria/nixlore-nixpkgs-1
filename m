From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skippy-tools: init at 0.80.13
Date: Fri, 06 Nov 2026 23:19:55 +0000
Message-ID: <583562.c6698303704@nixpkgs.nixlore.dev>
In-Reply-To: <583562@nixpkgs.nixlore.dev>
References: <583562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583562#issuecomment-6698303704
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106231955.hYEjlllR8uEFHaze9LZH77dz_c6p7TgrYs2__B1sPKU@z>

Updated: every source edit now fails loudly and says why. skippy-quantize builds without its dynamic loader as upstream's own standalone build does, the ggml link edit links Mesh-LLM/mesh-llm#2885, and the test edit is gone: the tests read llama.cpp from `.deps/llama.cpp`, as in mesh-llm. Removed the duplicate `NIX_LDFLAGS`, unused inputs and the help test that repeated the install check. `cacert` stays: skippy-correctness's tests build an HTTP client. `metrics-server` is left out: it's upstream's benchmark OTLP receiver and its name collides with kubernetes-metrics-server. No `mainProgram`, as there are four tools.

*Prepared with Claude Code (claude-opus-5-5).*
