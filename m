From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 13 Jun 2025 19:53:56 +0000
Message-ID: <406725.c2971505476@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2971505476
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/990b687430d6bef9f7bc514ad79b0be7cf4c343f/pkgs/by-name/no/nordvpn/package.nix#L158

@SanferDsouza , I tried working on enabling meshnet support by packaging and including the rust library `libtelio`: 

- https://github.com/SanferDsouza/nixpkgs/compare/nordvpn...ruffsl:nordvpn-ruffsl
- https://github.com/NixOS/nixpkgs/compare/990b687430d6bef9f7bc514ad79b0be7cf4c343f...c9c452809e6dfa6dd992e532a38561e5032cf146

However, I'm afraid I don't know enough about golang to resolve this build error related to the rust bindings:

```shell
ruffsl@nix ~/g/N/n/p/b/n/nordvpn (nordvpn-ruffsl)> nix build
error: builder for '/nix/store/47rnzcvih8180rmczibwwwwih9m1q361-nordvpn-3.20.3.drv' failed with exit code 1;
       last 16 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/i7hvj7mkx86i97sv4sb78kl98v23d9n6-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage ./cmd/cli
       > Building subPackage ./cmd/daemon
       > # github.com/NordSecurity/libtelio-go/v5
       > vendor/github.com/NordSecurity/libtelio-go/v5/telio.go:40:10: cannot define new methods on non-local type RustBuffer
       > vendor/github.com/NordSecurity/libtelio-go/v5/telio.go:44:10: cannot define new methods on non-local type RustBuffer
       > vendor/github.com/NordSecurity/libtelio-go/v5/telio.go:48:10: cannot define new methods on non-local type RustBuffer
       > vendor/github.com/NordSecurity/libtelio-go/v5/telio.go:52:10: cannot define new methods on non-local type RustBuffer
       > vendor/github.com/NordSecurity/libtelio-go/v5/telio.go:57:10: cannot define new methods on non-local type RustBuffer
       > vendor/github.com/NordSecurity/libtelio-go/v5/telio.go:64:10: cannot define new methods on non-local type RustBuffer
       For full logs, run:
         nix log /nix/store/47rnzcvih8180rmczibwwwwih9m1q361-nordvpn-3.20.3.drv
```

Perhaps you or the upstream maintainer may have an idea on how their Debian build scripts avoid this same issue?
- https://github.com/NordSecurity/nordvpn-linux/issues/355#issuecomment-2971525072
