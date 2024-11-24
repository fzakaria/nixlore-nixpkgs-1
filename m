From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: 1.8.3 -> 1.8.4
Date: Sun, 24 Nov 2024 20:57:50 +0000
Message-ID: <352823.c2496229721@nixpkgs.nixlore.dev>
In-Reply-To: <352823@nixpkgs.nixlore.dev>
References: <352823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352823#issuecomment-2496229721
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update broke gitstatus on x86_64-darwin:

```
gitstatus-x86_64-darwin> clang++  obj/tag_db.o  obj/arena.o  obj/strings.o  obj/gitstatus.o  obj/repo_cache.o  obj/repo.o  obj/thread_pool.o  obj/timer.o  obj/request.o  obj/response.o  obj/check_dir_mtime.o  obj/git.o  obj/logging.o  obj/options.o  obj/index.o  obj/dir.o -pthread  -lgit2  -o usrbin/gitstatusd
gitstatus-x86_64-darwin> ld: library not found for -lgit2
gitstatus-x86_64-darwin> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
gitstatus-x86_64-darwin> make: *** [Makefile:25: usrbin/gitstatusd] Error 1
```

#358800 #358116
