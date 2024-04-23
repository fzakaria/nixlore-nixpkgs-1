From: "imran-iq" <imran-iq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] taskwarrior3: 3.0.0-unstable-2024-04-07 -> 3.0.2
Date: Tue, 23 Apr 2024 20:07:46 +0000
Message-ID: <305650.c2073355775@nixpkgs.nixlore.dev>
In-Reply-To: <305650@nixpkgs.nixlore.dev>
References: <305650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305650#issuecomment-2073355775
X-GitHub-Login: imran-iq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to add that this fails to build on darwin with:

```
      last 10 log lines:
       > [100%] Linking CXX executable calc
       > ld: framework not found Security
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [src/CMakeFiles/task_executable.dir/build.make:106: src/task] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:436: src/CMakeFiles/task_executable.dir/all] Error 2
       > ld: framework not found Security
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[2]: *** [src/CMakeFiles/calc_executable.dir/build.make:106: src/calc] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:467: src/CMakeFiles/calc_executable.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
```

and possibly needs something like this: https://github.com/NixOS/nixpkgs/blob/7035968845f28df0f28992b2f4362a78cc8d0b12/pkgs/development/tools/misc/rustywind/default.nix#L21-L24

Opened: https://github.com/NixOS/nixpkgs/pull/306662 for this
