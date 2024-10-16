From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages_12: build from monorepo source
Date: Wed, 16 Oct 2024 11:36:46 +0000
Message-ID: <348568.c2416553240@nixpkgs.nixlore.dev>
In-Reply-To: <348568@nixpkgs.nixlore.dev>
References: <348568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348568#issuecomment-2416553240
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But for libunwind I can't find such a difference.

Darwin uses the system unwinder by default, so it can use the standard `stdenv` to build libunwind.

The `bootstrapStdenv` provides a Darwin SDK without any propagated inputs. It’s used to avoid infinite recursions (typically when cross-compiling). In LLVM’s case, it needs to use the `bootstrapStdenv` to build libc++ and compiler-rt because those packages are transitive dependencies of `xcrun`, which is propagated by the SDK (the new Darwin `stdenv` includes `xcrun` by default).
