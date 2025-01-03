From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: cc-wrapper.sh not detecting c++ files by extension
Date: Fri, 03 Jan 2025 18:58:50 +0000
Message-ID: <357527.c2569680867@nixpkgs.nixlore.dev>
In-Reply-To: <357527@nixpkgs.nixlore.dev>
References: <357527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357527#issuecomment-2569680867
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No harm done, it’s only in `staging` so only a couple of contributors have been hit by this so far :)

The long‐term plan involves moving more functionality into compiler drivers and configuring them with fixed flags and configuration files rather than having a wrapper that re‐parses the whole command line. So we’d hope that we can, say, specify C++ include directories for the compiler to use only when compiling C++, and let it determine whether it is or not by itself. The ideal is that we wouldn’t be parsing any flags ourselves at all. That’s a pretty long road, though, since our wrappers do some weird stuff and the compiler frontends aren’t always that flexible; it would require working with upstream and thinking hard about what functionality we need and how to provide it. If we can solve the immediate issue with this PR then it should be okay to bring this approach back temporarily, but probably anything like this we do in these wrappers will never be wholly correct.

FWIW, in this case I suspect the issue was https://github.com/GasInfinity-Forks/nixpkgs/blob/8e3b8e080571ee2c8a2bf6c31a4f10b093547d93/pkgs/build-support/cc-wrapper/cc-wrapper.sh#L181-L183 and perhaps that might be exposing some other problem in our WASM machinery (i.e. some dubious value of `NIX_CXXSTDLIB_LINK` for the platform).
