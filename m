From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Fri, 30 May 2025 21:08:13 +0000
Message-ID: <398727.c2923497699@nixpkgs.nixlore.dev>
In-Reply-To: <398727@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#issuecomment-2923497699
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could we not have upstream provide a way to use the system libcxx?

Do you mean system libc++ or system libc++abi?

Using the system libc++abi is supported upstream, but if you use it, its symbols will not be reexported from libc++. This causes link errors similar to https://github.com/NixOS/nixpkgs/issues/166205. According to https://github.com/llvm/llvm-project/issues/78860#issuecomment-1904402046, not reexporting the symbols is intentional. However, the reasoning doesn’t apply in nixpkgs because we know what version of the system libc++abi we’re targeting.

The approach I took was to generate the symbol lists in `darwin.libcxxabi`. It knows what version it is and extract the symbols from the stubs. Most of the patches are backports of the system libc++abi functionality to older versions of LLVM, which didn’t support using the system libc++ (because nixpkgs supports LLVM 12–20 and git). For current versions, the patch leverages existing cxxabi-reexports infrastructure to reexport from the system libc++abi.

Given that most of these patches are for older versions or add a capability upstream doesn’t intentionally doesn’t support, I don’t know what would be appropriate to upstream. It seems like these patches are specific to our situation.

If you mean using the system libc++, that shouldn’t require any patches to LLVM. We simply don’t use the one built by LLVM, which requires changes to the LLVM derivation but not to LLVM itself. We just don’t use LLVM’s libc++ and set `cc.libcxx` to `darwin.libcxx` in the right places.
