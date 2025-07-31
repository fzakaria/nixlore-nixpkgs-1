From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu 2.4 segfaults on Darwin
Date: Thu, 31 Jul 2025 13:41:22 +0000
Message-ID: <329073.c3140026391@nixpkgs.nixlore.dev>
In-Reply-To: <329073@nixpkgs.nixlore.dev>
References: <329073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329073#issuecomment-3140026391
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - host os: `Darwin 20.4.0, macOS 11.3.1`

Looks like [Zig 0.14 has dropped support for anything older than macOS 13](https://github.com/ziglang/zig/issues/24400#issuecomment-3060652992). I ran into similar issues back when they dropped macOS 10.15, and had to switch back to the C version, `ncdu_1`. Fortunately that's still being maintained.

**Edit**: I tried building `ncdu.override { zig_0_14 = zig_0_13; }`, but I just get:

```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xhmhnsv835z53zkzli92903m470flkqp-ncdu-2.8.2.tar.gz
source root is ncdu-2.8.2
setting SOURCE_DATE_EPOCH to timestamp 1746104391 of file "ncdu-2.8.2/ncdu.1"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
zig build flags: -Dcpu=baseline --release=safe -Dpie=true
/private/tmp/nix-build-ncdu-2.8.2.drv-0/ncdu-2.8.2/build.zig:25:10: error: no field named 'root_module' in struct 'Build.ExecutableOptions'
/nix/store/ra3yizw525r4rf0nrpr2yhggyzpbwfq9-zig-0.13.0/lib/zig/std/Build.zig:638:31: note: struct declared here
```

so it looks like it really does need the newer version of Zig.
