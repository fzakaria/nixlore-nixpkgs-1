From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdqsort: init at unstable-2021-03-14
Date: Wed, 18 Jun 2025 22:50:59 +0000
Message-ID: <417794.c2985950396@nixpkgs.nixlore.dev>
In-Reply-To: <417794@nixpkgs.nixlore.dev>
References: <417794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417794#issuecomment-2985950396
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jherland failure on aarch64-linux

```
bench/bench.cpp:32:10: error: #error no rdtsc implementation
   32 |         #error no rdtsc implementation
      |          ^~~~~
bench/bench.cpp: In function 'int main()':
bench/bench.cpp:141:38: error: 'rdtsc' was not declared in this scope
  141 |                     uint64_t start = rdtsc();
      |                                      ^~~~~
error: builder for '/nix/store/9hxpk9nv2hfgyc96q51gqmr7krkk8jgq-pdqsort-bench-0-unstable-2021-03-14.drv' failed with exit code 1;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7q1qgmyqg2kwqz5lprpbj5r88rzw0pyx-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: checkPhase
       > bench/bench.cpp:32:10: error: #error no rdtsc implementation
       >    32 |         #error no rdtsc implementation
       >       |          ^~~~~
       > bench/bench.cpp: In function 'int main()':
       > bench/bench.cpp:141:38: error: 'rdtsc' was not declared in this scope
       >   141 |                     uint64_t start = rdtsc();
       >       |                                      ^~~~~
       For full logs, run:
         nix log /nix/store/9hxpk9nv2hfgyc96q51gqmr7krkk8jgq-pdqsort-bench-0-unstable-2021-03-14.drv
```
