From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: add glibc.dev to default includes
Date: Thu, 13 Jun 2024 13:51:43 +0000
Message-ID: <319033.c2165739730@nixpkgs.nixlore.dev>
In-Reply-To: <319033@nixpkgs.nixlore.dev>
References: <319033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319033#issuecomment-2165739730
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so had a quick look, there are two distinct problems:
- that warning is printed because bpftrace cannot guess the kernel location (src/utils.cpp `get_kernel_dirs()`) - in the BTF case that directory shouldn't actually be needed, but I guess something got mixed up here.
Either way, since we stopped building bpftrace as a kernel package we no longer have access to the kernel sources (they're not available in /run/booted-system), so this part only worked because of the kheaders extraction; since we do have kheader we could just extract it (being a bit more careful than the version in bpftrace that got a CVE... For example not extracting it in a world-writable directory!), but since it's not needed I'll have a second look to try to only print the warning if it's really needed.
- in the BTF case we don't need the kernel headers, but we apparently need the glibc headers (for things like AF_INET) as you've added here -- looking at the bt files actually most don't include anything with BTF, you were unlucky looking at tcp one :/
Anyway, bpftrace tries to get it from `clang -Wp,-v -x c -fsyntax-only /dev/null` in src/clang_parser.cpp `system_include_paths()` but this is calling an unqualified clang-<major> which is unlikely to be in PATH.

Running that on my system gives:
```
 /nix/store/nz8z2b1q8mypm5m4mg9wv33rxwvazl73-clang-wrapper-16.0.6/resource-root/include (which is /nix/store/8g97fdfhjqyc38jpjz32p1nxyh3b0jx0-clang-16.0.6-lib/lib/clang/16/include)
 /nix/store/gzxqm8dyfirbysqjhh78ivam62ll0m87-glibc-2.39-5-dev/include
```
so it's a bit more than the glibc one, but it shouldn't be too hard to just patch that function to return these paths from build time (and since it's a native input that should work for cross? bpftrace derivation already pulls in clang-lib and glibc so that's probably already a problem if that doesn't work)

Just fixing that will fix the tcp*.bt examples, similarly to what your patch does.
I think it's cleaner than wrapping bpftrace even if it's a bit more intrusive, if only because I think these paths aren't always added (in the non-BTF case we don't want them afaiu, because we use kernel headers instead)

Ran out of time for tonight, but I'll do that unless you want to get your hands dirty :)

Recap short term:
1. patch `ClangParser::system_include_paths()` to return glibc/clang-lib paths directly
2. patch `get_kernel_dirs()`

Longer term (to be sent upstream):
1. add a CMake option to override system includes and bypass `system_include_paths()` if set, and use that
2. work out how to have `get_kernel_dirs()` only called if really required (non-btf) with upstream, so we won't need to patch it anymore
