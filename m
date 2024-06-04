From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zig-0.12.0
Date: Tue, 04 Jun 2024 21:22:58 +0000
Message-ID: <317055.c2148438395@nixpkgs.nixlore.dev>
In-Reply-To: <317055@nixpkgs.nixlore.dev>
References: <317055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317055#issuecomment-2148438395
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the build should succeed if  if `strictDeps = true;` is removed from the derivation. it looks like `libclang` is in the buildInputs and thus in CMAKE_PREFIX_PATH so cmake picks up the unwrapped clang which can't locate any header files. however, when removing `strictDeps = true;` the wrapped clang will also be in `CMAKE_PREFIX_PATH` and thus cmake will use the wrapper to compile and the build will succeed.

this can also be fixed when `strictDeps = true;` by adding `stdenv.cc` to `buildInputs`  before `libclang`.

still -- all the fixes seem kind of weird. should work with `strictDeps` and why does `stdenv.cc` need to be added to `buildInputs` and not `nativeBuildInputs`?

also -- the breakages / fix can be tested on linux using `clangStdenv` eventhough the error messages are different.
