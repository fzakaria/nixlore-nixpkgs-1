From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crowdsec: SIGILL illegal instruction on aarch64-linux
Date: Sun, 26 Jan 2025 14:35:43 +0000
Message-ID: <375943.c2614450469@nixpkgs.nixlore.dev>
In-Reply-To: <375943@nixpkgs.nixlore.dev>
References: <375943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375943#issuecomment-2614450469
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the regular compilation instructions on my raspi works fine:

```
git clone https://github.com/crowdsecurity/crowdsec.git
cd crowdsec

nix-shell -p go gcc gnumake pkg-config re2.dev libgcc

export GOARCH=arm
export CGO=1
make BUILD_VERSION=v1.6.4
```

This produces `cmd/crowdsec/crowdsec` and `cmd/crowdsec-cli/cscli` binaries that run as expected.

The only major difference I see here is that the Nix package is being built with `GOARCH=arm64`: https://github.com/NixOS/nixpkgs/blob/9ef2bc116d512646a8bf2479e2c5753d312e42da/pkgs/development/compilers/go/1.23.nix#L26
which is in line with what the Go docs seem to suggest for an armv8 CPU (see https://go.dev/wiki/GoArm). Recompiling with this set instead though results in exactly the same binary that also works, so it's not that.
