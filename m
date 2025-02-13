From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: 0.1.3 -> 0.1.4
Date: Thu, 13 Feb 2025 09:39:09 +0000
Message-ID: <381645.r2614419791@nixpkgs.nixlore.dev>
In-Reply-To: <381645@nixpkgs.nixlore.dev>
References: <381645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381645#pullrequestreview-2614419791
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `installShellCompletion` is failing too :/
```
Running phase: installPhase
panic: open /etc/protocols: operation not permitted

goroutine 1 [running]:
panic: panic: modernc.org/libc/honnef.co/go/netdb.init.0(open /etc/protocols: operation not permittedopen /etc/protocols: operation not permitted)
        modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go:700 +0x6f3




goroutine 1 [goroutine running1]:
 [running]:
modernc.org/libc/honnef.co/go/netdb.init.0(modernc.org/libc/honnef.co/go/netdb.init.0)
        (modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go)
:       700modernc.org/libc@v1.55.3/honnef.co/go/netdb/netdb.go +:0x6f3700
 +0x6f3
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/mqycs9bhbg9pa08m2789xm8qj5si04xm-optinix-0.1.4/share/bash-completion/completions/optinix.bash' does not exist or has zero size
```

I'm not sure if we should skip it...
