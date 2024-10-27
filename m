From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.clang: Drop CLANG_DEFAULT_CXX_STDLIB
Date: Sun, 27 Oct 2024 22:41:42 +0000
Message-ID: <351685.c2440202108@nixpkgs.nixlore.dev>
In-Reply-To: <351685@nixpkgs.nixlore.dev>
References: <351685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351685#issuecomment-2440202108
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is not obvious to me how it helps rebuilding clang. what scenarios does this cause additional rebuilds? I'd think that dropping the cc-wrapper duplicate would be preferable over dropping properly setting the default at compile time.

The code removed here gets rid of the only place I can see where the clang derivation varies by targetPlatform.

Clang is a cross compiler by default. So in the best case you only need to build it once and then you can use it for various things by passing different parameters to it. What I want is to use the clang provided by the existing public build, so I don't need to rebuild it, but then use crossSystem to target something else.

This can be arranged with `import <nixpkgs> { crossSystem = ...; config.replaceCrossStdenv = { buildPackages, baseStdenv }: somethingInvolving buildPackages.llvmPackages.clang-unwrapped; }` to substitute in the compiler from buildPackages, but because the build varies according to the targetPlatform, this requires a rebuild of clang for each one, even though they are functionally identical. This isn't necessary - the wrapper is incredibly cheap to rebuild compared with rebuilding the compiler, it is better if the flag lives there.
