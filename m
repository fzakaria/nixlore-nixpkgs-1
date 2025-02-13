From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: 0.1.3 -> 0.1.4
Date: Thu, 13 Feb 2025 08:55:26 +0000
Message-ID: <381645.c2655918528@nixpkgs.nixlore.dev>
In-Reply-To: <381645@nixpkgs.nixlore.dev>
References: <381645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381645#issuecomment-2655918528
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails in the `darwin` sandbox:
```
Running phase: checkPhase
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0()
        /private/tmp/nix-build-optinix-0.1.4.drv-0/source/vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go:700 +0x640
FAIL    gitlab.com/hmajid2301/optinix/cmd       0.185s
```

I think that the only solution is to set 
```nix
# Fails in the sandbox with:
# panic: open /etc/protocols: operation not permitted
doCheck = !stdenv.hostPlatform.isDarwin;
```
