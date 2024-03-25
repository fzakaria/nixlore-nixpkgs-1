From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix blasSupport
Date: Mon, 25 Mar 2024 18:29:41 +0000
Message-ID: <298567.c2018646672@nixpkgs.nixlore.dev>
In-Reply-To: <298567@nixpkgs.nixlore.dev>
References: <298567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298567#issuecomment-2018646672
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strange that it was not failing in the configure step without ~blas~ openblas
https://github.com/ggerganov/llama.cpp/blob/b06c16ef9f81d84da520232c125d4d8a1d273736/CMakeLists.txt#L296
cause the cmake file looks for openblas64.pc and if that fails openblas.pc and should abort if not found. It did use to fail because i fixed it (added openblas64.pc) for ZHF 23.11.

anyway. the aarch64-darwin build fails.
