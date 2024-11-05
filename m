From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Tue, 05 Nov 2024 23:26:38 +0000
Message-ID: <353709.c2458399041@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2458399041
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system, manually (as in: typing it into my terminal) running `npm ci` in a repo also hangs the `npm ci` process. The build is not running through `nix`. The process is un-sigkill-able.

My system is running on nixpkgs commit 807e9154dcb16384b1b765ebe9cd2bba2ac287fd.

**Edit:** Steps to reproduce (at least on my machine):

1. `cd` into a project that uses `npm`. (I don't yet know if this works on all repos or only more complicated ones.)
2. Run `rm -r node_modules`
3. Run `npm ci`. Note that this time, it completes and exits successfully, as expected.
4. Run `npm ci` immediately afterwards (may be time sensitive). Note that it appears to hang, the little spinner spinning indefinitely, without any other output.
5. Press Ctrl+C. Note that the `npm ci` process still exists, but now in its un-SIGKILL-able state. Since the process still exists, you are not dumped back in your shell prompt either.

I kept running `npm ci` in different ways (but in the same repository). Roughly every second `npm ci` call seemed to get stuck. These patterns seemed to hold most of the time:

1. After a **successful** run of `npm ci`, an immediate rerun seems to get **stuck**.
2. After a **stuck** run of `npm ci`, an immediate rerun seems to **succeed**.
3. After a **successful** run of `npm ci`, a rerun after a wait of a minute or so seems to succeed or get stuck **randomly**.
4. After a **stuck** run of `npm ci`, a rerun after a wait of a minute or so seems to **succeed**.
