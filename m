From: "ntkme" <ntkme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stub-ld does not throw `ENOENT` like missing ld.so
Date: Mon, 23 Sep 2024 23:25:41 +0000
Message-ID: <344080.c2369766622@nixpkgs.nixlore.dev>
In-Reply-To: <344080@nixpkgs.nixlore.dev>
References: <344080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344080#issuecomment-2369766622
X-GitHub-Login: ntkme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are we certain that it can?

I double checked the man page of `execve`, and the answer is probably not... So it seems the error is raised by `execve` not ld.so, that if ld.so exists, `execve` simply won't throw the same error.

> ENOENT The file pathname or a script or ELF interpreter does not exist.
