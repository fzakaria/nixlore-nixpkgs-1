From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Sun, 12 Jan 2025 20:20:03 +0000
Message-ID: <371242.c2585902938@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2585902938
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing postgresql_17 fail on x86_64-darwin (native, not using Rosetta) due to a similar error:
```
# postmaster failed, examine "/private/tmp/nix-build-postgresql-17.2.drv-9/postgresql-17.2/src/test/modules/test_dsa/log/postmaster.log" for the reason
Bail out!make[3]: *** [../../../../src/makefiles/pgxs.mk:454: check] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-postgresql-17.2.drv-9/postgresql-17.2/src/test/modules/test_dsa'
```
From postmaster.log:
```
2025-01-12 20:09:04.866 UTC postmaster[43460] FATAL:  could not create shared memory segment: No space left on device
2025-01-12 20:09:04.866 UTC postmaster[43460] DETAIL:  Failed system call was shmget(key=548508689, size=56, 03600).
2025-01-12 20:09:04.866 UTC postmaster[43460] HINT:  This error does *not* mean that you have run out of disk space.  It occurs either if all available shared memory IDs have been taken, in which case you need to raise the SHMMNI parameter in your kernel, or because the system's overall limit for shared memory has been reached.
	The PostgreSQL documentation contains more information about shared memory configuration.
2025-01-12 20:09:04.866 UTC postmaster[43460] LOG:  database system is shut down
```
I'm using the default values for the shared memory sysctls:
```
IPC status from <running system> as of Sun Jan 12 14:17:51 CST 2025
shminfo:
	shmmax: 4194304	(max shared memory segment size)
	shmmin:       1	(min shared memory segment size)
	shmmni:      32	(max number of shared memory identifiers)
	shmseg:       8	(max shared memory segments per process)
	shmall:    1024	(max amount of shared memory in pages)
```
The tests still fail after increasing `kern.sysv.shmall` to 25600 and `kern.sysv.shmmax` to 52428800. I also tried to increase `shmmni` but it failed with a permission error ([due to SIP?](https://stackoverflow.com/questions/41722045/operation-note-permitted-when-trying-to-change-kern-sysv-shmmni-on-mac-os-x)).
