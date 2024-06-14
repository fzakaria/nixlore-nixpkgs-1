From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Fri, 14 Jun 2024 18:37:43 +0000
Message-ID: <319137.c2168565435@nixpkgs.nixlore.dev>
In-Reply-To: <319137@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#issuecomment-2168565435
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah yeah might be; `clog` tests set CXX 11. i disabled that & it looks like there's another error with this:

```
CMake Error: install(EXPORT "abslTargets" ...) includes target "test_allocator" which requires target "gmock" that is not in any export set.
```

...which i think is resolved by applying [this patch](https://github.com/microsoft/onnxruntime/commit/b522df0ae477e59f60acbe6c92c8a64eda96cace) from upstream which isn't in 1.18.0...?

i guess i didn't run into this at work b/c we're on older versions of `gtest` & `abseil-cpp` (from 23.11); rebuilding `onnxruntime` & i'll push changes if it passes i guess.
