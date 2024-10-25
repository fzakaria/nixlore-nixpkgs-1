From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add riscv64-linux to platforms
Date: Fri, 25 Oct 2024 08:23:27 +0000
Message-ID: <343907.c2437190419@nixpkgs.nixlore.dev>
In-Reply-To: <343907@nixpkgs.nixlore.dev>
References: <343907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343907#issuecomment-2437190419
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The indirect dependency `tinysparql` currently fails on riscv64-linux. See the corresponding [upstream issue](https://gitlab.gnome.org/GNOME/tinysparql/-/issues/474). 

Building with those checks disabled:
```
overlays='[(_: super: { tinysparql = super.tinysparql.overrideAttrs (_: { doCheck = false; }); }) ]'
attributes=(jdk{17,21,23} jre{17,}_minimal.tests.jre_minimal-hello{-logging,})
nix-build --arg overlays "$overlays" ${attributes[@]/#/-A }
```
passes on my machine.
