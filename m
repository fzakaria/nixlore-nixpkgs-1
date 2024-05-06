From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libuv (riscv64)
Date: Mon, 06 May 2024 05:40:43 +0000
Message-ID: <304666.c2095231750@nixpkgs.nixlore.dev>
In-Reply-To: <304666@nixpkgs.nixlore.dev>
References: <304666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304666#issuecomment-2095231750
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you are using qemu-user binfmt on x86_64 system to run riscv64 binaries?

1. Tests `udp_multicast_interface`, `udp_multicast_interface6`, and `udp_no_autobind` are known to fail under QEMU.
   - https://github.com/libuv/libuv/blob/v1.48.0/test/test-udp-multicast-interface.c#L59
   - https://github.com/libuv/libuv/blob/v1.48.0/test/test-udp-multicast-interface6.c#L59
   - https://github.com/libuv/libuv/blob/v1.48.0/test/test-udp-options.c#L133

   To disable them, a switch `-DQEMU=ON` should be used ([ref](https://www.github.com/libuv/libuv/issues/3404#issuecomment-1006480917)).
   This switch affects only tests, not the library itself.
   Perhaps we need to add this switch to the nix expression.

2. The test `fork_threadpool_queue_work_simple` is not among tests being disabled under `QEMU` flag.
   Perhaps, it is failing only under qemu-user, but not qemu-system?
   Needs to be investigated/reported to the upstream.

3. I've tried to build this on a native RISC-V machine, not QEMU.
   None of these tests failed.

4. However, I've got a new failure on a native machine:

   ```
   not ok 242 - spawn_exercise_sigchld_issue
   # timeout
   # Output from process `spawn_exercise_sigchld_issue`: (no output)
   ```

   This could be caused by slow hardware, or my system being overloaded by other processes, or different nixpkgs revision.
   Also needs to be investigated.
   Maybe we should add it to `toDisable`, like other tests that are timing out on slow machines.
