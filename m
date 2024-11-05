From: "nadiaholmquist" <nadiaholmquist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cemu: 2.0-92 -> 2.2
Date: Tue, 05 Nov 2024 12:08:12 +0000
Message-ID: <350100.c2457000428@nixpkgs.nixlore.dev>
In-Reply-To: <350100@nixpkgs.nixlore.dev>
References: <350100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350100#issuecomment-2457000428
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `glslang` issue is an easy fix without needing to downgrade the dependency.

According to glslang's README, the libraries have been consolidated into the main `glslang` library, but Cemu links the `glslang::SPIRV` target, which now provides an empty library. Seems to be a backwards-incompatible change and other things that use it should probably be checked.

You can patch `src/Cafe/CMakeLists.txt` to replace `glslang::SPIRV` with `glslang::glslang` and the package will build successfully.
