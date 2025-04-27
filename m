From: "pcc" <pcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: stop passing --with-ld when cross compiling
Date: Sun, 27 Apr 2025 20:52:35 +0000
Message-ID: <400734.c2833635694@nixpkgs.nixlore.dev>
In-Reply-To: <400734@nixpkgs.nixlore.dev>
References: <400734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400734#issuecomment-2833635694
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I resolved the merge conflict on staging by effectively reverting 371a9fa6ebb510d5bf6006ea19b4b74cef14450e which looks like an alternative attempt to partially solve the problem but doesn't seem to work for overriding the linker search path (checked on Fedora by doing
```
cd /tmp; touch foo.c; strace -s9999 -f -o strace.log gcc -B/tmp/foo- foo.c
```
and didn't find `foo-ld` in strace.log).
