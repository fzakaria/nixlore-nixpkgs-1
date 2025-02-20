From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Thu, 20 Feb 2025 21:14:13 +0000
Message-ID: <371242.c2672697582@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2672697582
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into this again and here are some observations:
- At first I ran various builds of `postgresql` in different versions and some packages with `postgresqlTestHook` successfully, both on x86_64 and aarch64. I was not able to reproduce the error at all.
- At some point, suddenly they started to fail. And then **all of them** started to fail with the same error.
- All of this on the same machine, the community builder.
- No specific high load / memory pressure or anything.
- It also happens when I run initdb manually outside nix. So actually unrelated to nix and/or any sandboxing issues.

The current `sysctl` settings regarding shared memory are:
```
kern.sysv.shmmax: 4194304
kern.sysv.shmmin: 1
kern.sysv.shmmni: 32
kern.sysv.shmseg: 8
kern.sysv.shmall: 1024
```
One further note: The `shmget` call that is failing is trying to request **56 bytes** of memory. It's... unlikely that I can still navigate in the shell and run initdb, if I have less than 56 bytes of memory available...

There is an interesting comment in the postgres source code about this topic here:

https://github.com/postgres/postgres/blob/2c53dec7f4407c022f8b83e1a63fe0ae1bbb4dc2/src/backend/port/sysv_shmem.c#L42-L67

After googling around for this specific error **with size=56**... I found this:

https://discourse.nixos.org/t/nixbld-leaving-around-shared-memory-segments/30043/5

This seems to be on the point. The community-builder currently has some left-over shared memory segments:
```
> ipcs -ma
IPC status from <running system> as of Thu Feb 20 20:55:27 GMT 2025
T     ID     KEY        MODE       OWNER    GROUP  CREATOR   CGROUP NATTCH  SEGSZ  CPID  LPID   ATIME    DTIME    CTIME
Shared Memory:
m 32833536 0x11b4e1a3 --rw------- _nixbld14   nixbld _nixbld14   nixbld      0     56  67280  67280 18:44:33 18:45:11 18:44:33
m 24510465 0x11b4edc2 --rw------- _nixbld14   nixbld _nixbld14   nixbld      0     56  69961  69961 18:45:40 18:48:00 18:45:40
m 32178178 0x11b4d6b6 --rw------- _nixbld14   nixbld _nixbld14   nixbld      0     56  65288  65288 18:43:06 18:44:09 18:43:06
m 26738692 0x11b5fe7a --rw------- _nixbld14   nixbld _nixbld14   nixbld      0     56  78786  78786 18:48:28 18:52:40 18:48:28
m 786443 0x11b85786 --rw------- _nixbld13   nixbld _nixbld13   nixbld      0     56  29841  29841 19:04:24 19:05:24 19:04:24
```
The timings say that they were created when I first started to work on the community builder today. I tried to run some derivations with `postgresqlTestHook`, which failed for other reasons / got stuck - and then I cancelled the build for them. The first couple of tries that worked fine - but then, we were out of shared memory segments. And now, no other build will succeed.

Here's what happens, I think:
- We run any derivation running a postgresql cluster, e.g. via `postgresqlTestHook`.
- The derivation fails in the tests.
- The cluster is not shut down properly. Shared Memory segments are not released.
- Repeat a few times - and we can't run initdb anymore.

Since I don't have root access to the community builder, I can't clear those memory segments up for further testing.

This seems to go wrong in a couple of places:
- It's unclear why postgres even creates such big Sys V memory segments. We might be able to force it [to use mmap](https://www.postgresql.org/docs/current/runtime-config-resource.html#GUC-SHARED-MEMORY-TYPE).
- We might not clean up resources properly in `postgresqlTestHook`, but I'm not sure whether we actually can.
- Why does PostgreSQL leave those shared memory segments behind? Maybe it's killed and can't do anything about them anymore.
- Should Nix clean this up?
