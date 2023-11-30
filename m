From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.openai-triton_2.0.0_?= =?utf-8?q?=E2=86=92_2.1.1?=
Date: Thu, 30 Nov 2023 22:34:08 +0000
Message-ID: <271212.c1834666952@nixpkgs.nixlore.dev>
In-Reply-To: <271212@nixpkgs.nixlore.dev>
References: <271212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271212#issuecomment-1834666952
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This presents some complications for us, at least for the release of Triton which corresponds to PyTorch 2.1.1 -- we have different sources for CUDA and ROCm. (Hopefully this will be resolved as upstream continue to merge fixes for ROCm.)

Shouldn't be a problem if we use a (reasonably stable) commit on upstream. See https://github.com/openai/triton/tree/main/third_party

We'll likely need to set ``BACKEND`` and split out triton into ``openai-triton-cuda`` and ``openai-triton-rocm``, with ``openai-triton`` defaulting to one of the two. Of course, ``config.(cuda|rocm)Support`` can handle this as well, but we still want to split for caching purposes.
