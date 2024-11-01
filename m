From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd 18 is missing an include directory that is supposed to be installed
Date: Fri, 01 Nov 2024 11:15:12 +0000
Message-ID: <351962.c2451711564@nixpkgs.nixlore.dev>
In-Reply-To: <351962@nixpkgs.nixlore.dev>
References: <351962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351962#issuecomment-2451711564
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please can you share details about exactly how you are invoking clangd? What is the full path to the clangd you are invoking?

I note that `nixpkgs#clang-tools` provides a wrapper which puts the `resource-root` into `CPATH`. But you'll only get that if you're invoking clangd via wrapper provided by the `clang-tools` derivation -- and not if you get the one which happens to live the clang derivation's `/bin` directory.

https://github.com/NixOS/nixpkgs/blob/8dedccea6cea1e65bf74fc6c7f35e0aadf832a14/pkgs/development/compilers/llvm/common/clang-tools/wrapper#L21-L22
