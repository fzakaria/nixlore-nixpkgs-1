From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust debug symbols don't work on aarch64-darwin
Date: Thu, 16 Nov 2023 23:42:39 +0000
Message-ID: <262131.c1815503463@nixpkgs.nixlore.dev>
In-Reply-To: <262131@nixpkgs.nixlore.dev>
References: <262131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262131#issuecomment-1815503463
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately nixpkgs' lldb seems to be broken on MacOS:

```
$ nix shell nixpkgs#rustc nixpkgs#lldb -c rust-lldb result/bin/foo
(lldb) break set --name main
Breakpoint 1: where = foo`main, address = 0x0000000100001130
(lldb) run
error: shell expansion failed (reason: could not get support executable directory for lldb-argdumper tool). consider launching with 'process launch'.
(lldb) process launch
error: unable to locate debugserver
```
