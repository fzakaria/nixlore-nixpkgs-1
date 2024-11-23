From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] boost: 1.81 -> 1.86
Date: Sat, 23 Nov 2024 12:51:09 +0000
Message-ID: <356102.c2495469525@nixpkgs.nixlore.dev>
In-Reply-To: <356102@nixpkgs.nixlore.dev>
References: <356102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356102#issuecomment-2495469525
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a bit and I expect this to show up for other platforms as well. If you take a look at the code that produces the error: https://github.com/boostorg/stacktrace/blob/boost-1.86.0/src/from_exception.cpp#L162-L185
You will find that none of this should be evaluated if `BOOST_STACKTRACE_ALWAYS_STORE_IN_PADDING` is set to `0`. That value of that is set at https://github.com/boostorg/stacktrace/blob/boost-1.86.0/src/exception_headers.h#L9-L13.

Does `stdenv.hostPlatform.useLLVM` imply that `libcxx` is used?
If yes we can set `boost.stacktrace.from_exception=off` in that case and `define=BOOST_STACKTRACE_LIBCXX_RUNTIME_MAY_CAUSE_MEMORY_LEAK` otherwise.
If not then I don't know.
