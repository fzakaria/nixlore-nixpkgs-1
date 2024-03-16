From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-13
Date: Sat, 16 Mar 2024 18:05:11 +0000
Message-ID: <295458.c2002068617@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458#issuecomment-2002068617
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I've found the debugpy tests to be pretty flaky. Every time I've thought I've tackled the flakiness, the tests pass on my machine, but then often time out (and now hang) when other people try to build it. I've pretty much given up trying to fix it at this point.

For 1.8.1 though, I think it's just failing because it's [missing numpy](https://github.com/microsoft/debugpy/commit/b9b09e662fc6e8aa69de611d28e40b61137288cb#diff-27c5febcc9ce93e8e5341f263b7d68962733b8a2a86c583723d025a1db39d7a3R18).

I think it would make sense to keep `test_attach_pid_client` disabled with all it's flakiness, although with that disabled we won't be verifying the gdb/lldb patches & custom compilation of the attach library actually work.
