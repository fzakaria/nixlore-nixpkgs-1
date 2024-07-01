From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ethr
Date: Mon, 01 Jul 2024 20:22:26 +0000
Message-ID: <323873.c2200957067@nixpkgs.nixlore.dev>
In-Reply-To: <323873@nixpkgs.nixlore.dev>
References: <323873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323873#issuecomment-2200957067
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, buildGoModule
, fetchFromGitHub
}: buildGoModule rec {
  pname = "ethr";
  version = "1.0.0";

  src = fetchFromGitHub {
    owner = "microsoft";
    repo = "ethr";
    rev = "v${version}";
    hash = "sha256-MBbQbKE4QSqYtiKl1hlx7SzvT2uEPcgvLVM127iB5DU";
  };

  vendorHash = "";  # TODO

  meta = {
    description = "Ethr is a Comprehensive Network Measurement Tool for TCP, UDP & ICMP.";
    homepage = "https://github.com/microsoft/ethr";
    changelog = "https://github.com/microsoft/ethr/releases/tag/${src.rev}";
    license = lib.licenses.mit;
  };
}
```

During build we get:
```
go: github.com/microsoft/ethr imports
        golang.org/x/net/icmp: no required module provides package golang.org/x/net/icmp; to add it:
        go get golang.org/x/net/icmp
go: github.com/microsoft/ethr imports
        golang.org/x/net/ipv4: no required module provides package golang.org/x/net/ipv4; to add it:
        go get golang.org/x/net/ipv4
go: github.com/microsoft/ethr imports
        golang.org/x/net/ipv6: no required module provides package golang.org/x/net/ipv6; to add it:
        go get golang.org/x/net/ipv6
```
Not quiet sure how to adress these errors, because this is the first go module I'm trying to package, maybe someone can work with the above...
