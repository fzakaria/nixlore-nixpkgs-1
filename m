From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pynvml: 11.5.3 -> 12.0.0
Date: Fri, 24 Jan 2025 17:00:30 +0000
Message-ID: <375418.c2612991657@nixpkgs.nixlore.dev>
In-Reply-To: <375418@nixpkgs.nixlore.dev>
References: <375418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375418#issuecomment-2612991657
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this must be an issue with the `nvidia-ml-py` package since as of this PR that's where the actual `pynvml` module that loads the shared library is, so I'd expect `python3Packages.nvidia-ml-py.tests.tester-nvmlInit.gpuCheck` to be failing as well (I don't have a NixOS machine with CUDA to run this test, though), unless `nvidia-ml-py` needs to be explicitly added to `libraries` for this test (??).
