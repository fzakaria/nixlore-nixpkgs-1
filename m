From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensycl: 0.9.4 -> 24.10.0
Date: Tue, 26 Mar 2024 00:12:44 +0000
Message-ID: <295845.c2019140450@nixpkgs.nixlore.dev>
In-Reply-To: <295845@nixpkgs.nixlore.dev>
References: <295845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295845#issuecomment-2019140450
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't build with rocm without any modifications. I'm short on time as of now, but it looks like due to rocm providing an opencl implementation, the build system enables opencl support, which requires a patched version of the spirv-llvm-translator. It does build locally when I explicitly disable the opencl build.
I have not yet managed to make cmake use the translator from nixpkgs. Instead, it tries to download (and patch) the translator at build time.
