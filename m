From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trufflehog: fix Darwin builds
Date: Wed, 10 Apr 2024 23:35:02 +0000
Message-ID: <303228.c2048602080@nixpkgs.nixlore.dev>
In-Reply-To: <303228@nixpkgs.nixlore.dev>
References: <303228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303228#issuecomment-2048602080
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give a little more background about what I'm fixing here, this is a truncated copy of the current build failure on macOS:

```
❯ nix build github:NixOS/nixpkgs#trufflehog
error: builder for '/nix/store/9wkchm574y5xmwhixba0lqfd62419g25-trufflehog-3.72.0.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/9aa5qlzam7s413avx7i526263mj828ca-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > pkg/detectors/jdbc/sqlserver.go:9:2: cannot find module providing package github.com/microsoft/go-mssqldb: import lookup disabled by -mod=vendor
       > pkg/detectors/sqlserver/sqlserver.go:11:2: cannot find module providing package github.com/microsoft/go-mssqldb/msdsn: import lookup disabled by -mod=vendor
       For full logs, run 'nix log /nix/store/9wkchm574y5xmwhixba0lqfd62419g25-trufflehog-3.72.0.drv'.
```

It looks very similar to this earlier [build failure for Grafana](https://github.com/NixOS/nixpkgs/issues/273998)-- in fact it's the same dependencies that aren't vendored correctly, apparently due to some kind of case sensitivity issue.
