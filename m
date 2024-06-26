From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: go-1.22.4 with [Musl]
Date: Wed, 26 Jun 2024 22:17:40 +0000
Message-ID: <322760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322760
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix build nixpkgs#pkgsMusl.go



### Build log
This is the last bit, as it looks like a version problem didn't add more. If need be, I'll add more.
```
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
real-time non-blocking time  (microseconds, -R) unlimited
core file size              (blocks, -c) 0
data seg size               (kbytes, -d) unlimited
scheduling priority                 (-e) 30
file size                   (blocks, -f) unlimited
pending signals                     (-i) 125764
max locked memory           (kbytes, -l) 8192
max memory size             (kbytes, -m) unlimited
open files                          (-n) 1024
pipe size                (512 bytes, -p) 8
POSIX message queues         (bytes, -q) 819200
real-time priority                  (-r) 0
stack size                  (kbytes, -s) 8192
cpu time                   (seconds, -t) unlimited
max user processes                  (-u) 125764
virtual memory              (kbytes, -v) unlimited
file locks                          (-x) unlimited
/build/go/src /build/go
Building Go cmd/dist using /nix/store/zgn3hsnp6zb8yl425b6dpw60amqp67b2-gccgo-wrapper-12.3.0. (go1.18 gccgo (GCC) 12.3.0 linux/amd64)
found packages main (build.go) and building_Go_requires_Go_1_20_6_or_later (notgo120.go) in /build/go/src/cmd/dist
```

### Additional context

I'm using musl:
```
  nixpkgs.hostPlatform = {
    system = "x86_64-linux";
    config = "x86_64-unknown-linux-musl";
  };
```

apparently the go bootstrap is different on musl because go.dev does not provide binaries for musl systems, so we bootstrap via gccgo, which gets outdated from time to time (and apparently that just happened)
### Notify maintainers
@kalbasit 
@Mic92 
@zowoq 
@qbit 
@mfrw 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
.nixos on  main [!⇡] 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.6-zen1, NixOS, 24.05 (Uakari), 24.05.20240624.fc07dc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/r5clili0iqprbn4dnngkywsgxm51a5cw-source`
```
The channel is showing 23.11 because the iso i used was 23.11, however i'm using a flake with 24.05 as input.
this happend while i was trying to go to musl...

---


Afterword:
@yu-re-ka is helping me out here, but i'm clearly not that smart for this bug report, so any problems and mistakes here can be pointed out, and i'll do my best to help out

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322760
