From: "dominikpaulus" <dominikpaulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Tue, 29 Apr 2025 11:24:27 +0000
Message-ID: <375376.c2838454293@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2838454293
X-GitHub-Login: dominikpaulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only skimmed through the code right now, but IIUC:

`safe_fork()` is a non-trivial wrapper around `fork()` + `waitid()`. `manager_run_generators()` sets the `FORK_WAIT` bit, which means that we enter [this code path](https://github.com/systemd/systemd/blob/7d65961629a85baefe616981212243ac38919f6d/src/basic/process-util.c#L1666-L1685) in `pidref_safe_fork_full()`. That one will transform any non-zero exit codes from the children to `EPROTO` (which is the error message we observe in syslog).

In the child, `manager_execute_generators()` will timeout after ~2min (IIRC), returning `EXIT_FAILURE`, and thereafter, (in the parent process) `pidref_safe_fork_full()` will return and bubble up `EPROTO` to the code location in manager.c I linked above.

The generators do indeed run, I could observe the (hanging) fstab generator on my system when the issue occurred.
