From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_17.clang`: `clang` 17 cannot locate C++ std headers
Date: Sun, 25 Aug 2024 02:27:16 +0000
Message-ID: <273875.c2308626463@nixpkgs.nixlore.dev>
In-Reply-To: <273875@nixpkgs.nixlore.dev>
References: <273875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273875#issuecomment-2308626463
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out the problem. I had to explicitly pass includes for `glibc`'s include dir and a C++ stdlib impl header directory. Using `NIX_CFLAGS_COMPILE` or other similar arguments was not good enough. This might mean that we will have to wrap `clang-scan-deps`.
