From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu-arch: Failed to 'dlopen' libhsa-runtime64.so
Date: Sat, 28 Oct 2023 18:50:29 +0000
Message-ID: <263952.c1783896305@nixpkgs.nixlore.dev>
In-Reply-To: <263952@nixpkgs.nixlore.dev>
References: <263952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263952#issuecomment-1783896305
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will have to do this in ``rocmPackages.clang``, until ``rocm-device-libs``, ``rocm-comgr``, and ``hipcc`` are in the ROCm LLVM repo. (``5.8.0``? ``6.0.0``?)
Right now putting ``rocm-runtime`` into ``clang-unwrapped`` would just lead to a nasty circular dependency.
