From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stub-ld does not throw `ENOENT` like missing ld.so
Date: Fri, 27 Sep 2024 21:01:57 +0000
Message-ID: <344080.c2380054866@nixpkgs.nixlore.dev>
In-Reply-To: <344080@nixpkgs.nixlore.dev>
References: <344080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344080#issuecomment-2380054866
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. I'm not super clear on the structure here, but I suspect the ENOENT has to be produced before the process is replaced. By the time `ld.so` is running, it's too late to return ENOENT back to the calling code, because the calling code is gone.

If my understanding it correct, there should be no way to fix this while retaining stub-ld functionality, short of patching the kernel.
