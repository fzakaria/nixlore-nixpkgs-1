From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Fri, 21 Feb 2025 20:58:31 +0000
Message-ID: <371242.c2675528813@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2675528813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unclear why postgres even creates such big Sys V memory segments. We might be able to force it [to use mmap](https://www.postgresql.org/docs/current/runtime-config-resource.html#GUC-SHARED-MEMORY-TYPE).

I was again fooled by the output. While those memory segments are blocking, they are not big. Those are the same 56 bytes as can be seen in the SEGSZ column. This also means they can't be changed to mmap, because they are just allocated as some kind of lock on the data directory and this will always use sysv.

They are cleaned up on the Linux sandbox automatically, because Linux stores them on a tmpfs mounted at `/dev/shm`, which is entirely removed.

PostgreSQL removes them on INT, QUIT and TERM signals. But unsurprisingly doesn't on ABRT and KILL.

So I guess we can't do anything on the nixpkgs side.
