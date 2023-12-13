From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `llvmPackages_17.clang`: `clang` 17 cannot locate C++ std headers
Date: Wed, 13 Dec 2023 21:08:08 +0000
Message-ID: <273875.c1854702687@nixpkgs.nixlore.dev>
In-Reply-To: <273875@nixpkgs.nixlore.dev>
References: <273875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273875#issuecomment-1854702687
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need `llvmPackages_17.libcxxStdenv.mkDerivation`, because Redumper hardcodes `-stdlib=libc++`  inside [`CMakeLists.txt`](https://github.com/superg/redumper/blob/build_297/CMakeLists.txt#L70-L73) when it detects that Clang is used as a C++ compiler.
