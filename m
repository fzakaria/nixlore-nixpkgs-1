From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Fri, 27 Jun 2025 16:19:03 +0000
Message-ID: <420513.c3013610589@nixpkgs.nixlore.dev>
In-Reply-To: <420513@nixpkgs.nixlore.dev>
References: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513#issuecomment-3013610589
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update**: Stack traces are no longer requested here. If you already have bindfs 1.18+ (#398248) or you are not using bindfs, please open a new issue instead of replying here.

For anyone running into these mysterious SIGBUS crashes, can you possibly try to get a stack trace?

In particular, programs distributed through Nixpkgs should be the easiest to get exact information on, since we can know the file through the path.

Run `coredumpctl` now, find the line that correspond to your and note down the PID (second column, right after the time). If it's already missing (probably cleaned up), wait until after you get the next SIGBUS.

Then `coredumpctl debug {PID here} -A "-ex backtrace -ex quit"` (You need gdb for this. if you don't have it prefix with something like `nix shell nixpkgs#gdb -c ...`)

(Just to cover the bases: You may get a few warnings but just keep hitting return when it says to type `<RET>` for more until it's done. If you end up at a `(gdb)` prompt somehow type `quit` or ctrl-d to get out.)

The output shouldn't contain anything specific to you, except the command line, but do take a look in case there's something you don't want to share. Paste the entire output like this:
``````
(What you were doing)
```
... trace here
```
``````
Which GitHub shows as:

> (What you were doing)
>
>
>
> ```
> ... trace here
> ```
>
>
