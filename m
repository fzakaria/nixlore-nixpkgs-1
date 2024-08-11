From: "david-r-cox" <david-r-cox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-typify: 0.0.14 -> 0.1.0
Date: Sun, 11 Aug 2024 22:56:00 +0000
Message-ID: <333558.c2282915766@nixpkgs.nixlore.dev>
In-Reply-To: <333558@nixpkgs.nixlore.dev>
References: <333558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333558#issuecomment-2282915766
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch @lucasew. I wrapped it like @pbsds suggested and it appears to be fixed.

As a quick test, here's a Dockerfile that doesn't include rustfmt and successfully runs cargo-typify:
```
FROM nixos/nix:2.24.2
RUN mkdir -p /root/.config/nix && \
    echo "experimental-features = nix-command flakes" > /root/.config/nix/nix.conf
RUN curl -O https://raw.githubusercontent.com/oxidecomputer/typify/01f3e269a01b5eda87663bd5b162304bb306ad5b/example.json
RUN nix run github:integrated-reasoning/nixpkgs/cargo-typify#cargo-typify typify ./example.json  && \
    cat example.rs
```
