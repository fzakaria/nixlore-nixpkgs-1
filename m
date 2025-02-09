From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.57.0 -> 1.58.0
Date: Sun, 09 Feb 2025 23:24:57 +0000
Message-ID: <379812.c2646651212@nixpkgs.nixlore.dev>
In-Reply-To: <379812@nixpkgs.nixlore.dev>
References: <379812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379812#issuecomment-2646651212
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes in the main derivation. I tried it locally and it's not enough.
You need to disable the failing test(s):
```
buildPhase completed in 45 seconds
Running phase: checkPhase
ok      github.com/autobrr/autobrr/internal/action      0.253s
ok      github.com/autobrr/autobrr/internal/config      0.215s
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /private/tmp/nix-build-autobrr-1.58.0.drv-1/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x640
FAIL    github.com/autobrr/autobrr/internal/database    0.255s
```
