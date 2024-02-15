From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ollama: 0.1.17 -> 0.1.24
Date: Thu, 15 Feb 2024 21:44:43 +0000
Message-ID: <289108.c1947389144@nixpkgs.nixlore.dev>
In-Reply-To: <289108@nixpkgs.nixlore.dev>
References: <289108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289108#issuecomment-1947389144
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build on aarch64-darwin, and got errors trying to access the Accelerate and Metal libraries. I was able to fix those errors with the change I suggested above, but now I see this at the end of the log:
```
+ mkdir -p ../llama.cpp/build/darwin/arm64/metal/lib/
+ g++ -fPIC -g -shared -o ../llama.cpp/build/darwin/arm64/metal/lib/libext_server.dylib -arch arm64 -Wl,-force_load ../llama.cpp/build/darwin/arm64/metal/examples/server/libext_server.a ../llama.cpp/build/darwin/arm>
./gen_common.sh: line 57: g++: command not found
llm/generate/generate_darwin.go:3: running "sh": exit status 127
/nix/store/zf8hff9bnlfix7l7gjsnv3jc22lxzzxx-stdenv-darwin/setup: line 140: pop_var_context: head of shell_variables not a function context
```
