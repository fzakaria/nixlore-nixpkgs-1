From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use system rm and mktemp
Date: Fri, 17 May 2024 21:46:50 +0000
Message-ID: <310195.c2118419769@nixpkgs.nixlore.dev>
In-Reply-To: <310195@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195#issuecomment-2118419769
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-linux I have successfully built:
* tests.cc-wrapper.default
* tests.cc-wrapper.llvmTests (it has recurseIntoAttrs)
* tests.cc-wrapper.gccTests.gccStdenv
* tests.cc-wrapper.gccTests.gcc8Stdenv
* tests.cc-wrapper.gccTests.gcc9Stdenv
* tests.cc-wrapper.gccTests.gcc10Stdenv
* tests.cc-wrapper.gccTests.gcc11Stdenv
* tests.cc-wrapper.gccTests.gcc12Stdenv
* tests.cc-wrapper.gccTests.gcc13Stdenv

Next attributes are broken in nixos-unstable, nixos-23.11 and in this PR:
* tests.cc-wrapper.gccTests.gcc49Stdenv (it has some other issue about atomics, probably too old for them)
* tests.cc-wrapper.gccTests.gcc6Stdenv (due to #285016)
* tests.cc-wrapper.gccTests.gcc7Stdenv (due to #285016)
* tests.cc-wrapper.supported (it depends on both attributes above)
