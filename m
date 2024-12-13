From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_17.clang`: `clang` 17 cannot locate C++ std headers
Date: Fri, 13 Dec 2024 05:15:05 +0000
Message-ID: <273875.c2540571671@nixpkgs.nixlore.dev>
In-Reply-To: <273875@nixpkgs.nixlore.dev>
References: <273875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273875#issuecomment-2540571671
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the actual issue here is that CMake uses `clang-scan-deps` for clang 16+, and without `clang-tools` in `nativeBuildInputs` its heuristics manage to find the *unwrapped* `clang-scan-deps` and try (and fail) to use that instead of immediately erroring out.
