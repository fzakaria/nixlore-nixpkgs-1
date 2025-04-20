From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hipblas-common: fix and enable strictDeps
Date: Sun, 20 Apr 2025 22:44:29 +0000
Message-ID: <399731.c2817373504@nixpkgs.nixlore.dev>
In-Reply-To: <399731@nixpkgs.nixlore.dev>
References: <399731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399731#issuecomment-2817373504
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm understanding `strictDeps` from a cross-compiling perspective I feel like I can accept `rocm-cmake` belonging to `buildInputs`. If a CMake package is needed, then in most cases it should have the same architecture as the target arch (`buildinputs`) instead of the host triple (`nativeBuildInputs`). `rocm-cmake` is found through `find_package(ROCM config)`, so even though it doesn't have any architecture dependent artifacts it still has to belong to `buildInputs` under `strictDeps = true`.
