From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuls: 0.30.0 -> 0.32.0
Date: Fri, 13 Jun 2025 18:14:25 +0000
Message-ID: <416456.c2971174428@nixpkgs.nixlore.dev>
In-Reply-To: <416456@nixpkgs.nixlore.dev>
References: <416456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416456#issuecomment-2971174428
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416456`
Commit: `d31a8d6b86a93f4155c593bb94bcbb04d82d8a65`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vuls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vuls

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- vuls

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- vuls

---

Error logs: `x86_64-darwin`

vuls
<pre>Building subPackage ./scanner/trivy/jar
Building subPackage ./server
Building subPackage ./subcmds
Building subPackage ./tui
Building subPackage ./util
buildPhase completed in 12 minutes 5 seconds
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok  	github.com/future-architect/vuls/cache	3.714s
ok  	github.com/future-architect/vuls/config	3.677s
ok  	github.com/future-architect/vuls/config/syslog	0.782s
ok  	github.com/future-architect/vuls/contrib/snmp2cpe/pkg/cpe	0.861s
ok  	github.com/future-architect/vuls/contrib/trivy/parser/v2	3.938s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-vuls-0.32.0.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x70b
FAIL	github.com/future-architect/vuls/detector	4.500s
FAIL</pre>

---

Error logs: `aarch64-darwin`

vuls
<pre>Building subPackage ./scanner/trivy/jar
Building subPackage ./server
Building subPackage ./subcmds
Building subPackage ./tui
Building subPackage ./util
buildPhase completed in 6 minutes 59 seconds
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok  	github.com/future-architect/vuls/cache	0.438s
ok  	github.com/future-architect/vuls/config	0.351s
ok  	github.com/future-architect/vuls/config/syslog	0.151s
ok  	github.com/future-architect/vuls/contrib/snmp2cpe/pkg/cpe	0.149s
ok  	github.com/future-architect/vuls/contrib/trivy/parser/v2	0.366s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
	/private/tmp/nix-build-vuls-0.32.0.drv-1/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x648
FAIL	github.com/future-architect/vuls/detector	0.386s
FAIL</pre>

---

darwin is a sandbox-related failure I get on master as well.
