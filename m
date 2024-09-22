From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtf: 0-unstable-2024-08-30 -> 0-unstable-2024-09-13
Date: Sun, 22 Sep 2024 17:00:19 +0000
Message-ID: <343611.c2366874032@nixpkgs.nixlore.dev>
In-Reply-To: <343611@nixpkgs.nixlore.dev>
References: <343611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343611#issuecomment-2366874032
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why `test-hvm32-fep` and `test-pv64-debug-regs` aren't passing. Logs:

`test-pv64-debug-regs`:
```console
Executing 'xl create -p tests/debug-regs/test-pv64-debug-regs.cfg'
Executing 'xl console test-pv64-debug-regs'
Executing 'xl unpause test-pv64-debug-regs'
--- Xen Test Framework ---
Environment: PV 64bit (Long mode 4 levels)
Debugging facility tests
Test initial debug state
******************************
PANIC: Unhandled exception at e030:000000000010381a
Vec 13 #GP[0000]
******************************
```

`test-hvm32-fep`:
```console
Executing 'xl create -p tests/fep/test-hvm32-fep.cfg'
Executing 'xl console test-hvm32-fep'
Executing 'xl unpause test-hvm32-fep'
--- Xen Test Framework ---
Environment: HVM 32bit (No paging)
Test availability of HVM forced emulation prefix
Test result: FAILURE
```
