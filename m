From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Fri, 30 May 2025 08:07:04 +0000
Message-ID: <411966.c2921556425@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#issuecomment-2921556425
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The same assertion argument could be made for any other options, e.g., systemdSupport to false: don't be surprised if systemd integration stops working.
> 
> There is a **big** difference between enabling or disabling systemdSupport - and changing the block size: You can't go back. Once you have data, you can not change the block size anymore, because the on disk format is incompatible.
> 
> We should at least test what happens if you do that - does PostgreSQL give you a nice warning at startup? Then we can probably keep it as is, we already have a comment above the options telling users to be aware of the consequences. But if anything bad happens to the existing cluster data... then we'd need to do more. I doubt the latter, but it would be good to confirm.

Tested it with switching from 8kb to 16kb.

```log
2025-05-30 08:05:53.542 GMT [166289] FATAL:  database files are incompatible with server
2025-05-30 08:05:53.542 GMT [166289] DETAIL:  The database cluster was initialized with BLCKSZ 8192, but the server was compiled with BLCKSZ 16384.
2025-05-30 08:05:53.542 GMT [166289] HINT:  It looks like you need to recompile or initdb.
2025-05-30 08:05:53.542 GMT [166289] LOG:  database system is shut down
```
