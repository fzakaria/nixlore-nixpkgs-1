From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Wed, 05 Mar 2025 19:24:54 +0000
Message-ID: <380294.c2701866732@nixpkgs.nixlore.dev>
In-Reply-To: <380294@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#issuecomment-2701866732
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@louis-thevenet thanks for clarification,

to build for aarch64-linux using your approach you need something like
```
cd nixpkgs
cd pkgs/by-name/ye/yek
nix-build --expr "with import <nixpkgs> { system = \"aarch64-linux\"; }; callPackage ./package.nix {}"
```
what i was using
```
cd nixpkgs
nix-build --argstr system aarch64-linux -A yek
```
note in first approach, `import <nixpkgs>` will use nixpkgs either from your channel or flake registry and not from git checkout of nixpkgs repo
