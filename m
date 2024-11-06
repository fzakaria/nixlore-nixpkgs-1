From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove test-pkgs, buildPackages, and buildFreebsd from excluded-attrnames-at-any-depth
Date: Wed, 06 Nov 2024 12:28:03 +0000
Message-ID: <324696.c2459621809@nixpkgs.nixlore.dev>
In-Reply-To: <324696@nixpkgs.nixlore.dev>
References: <324696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324696#issuecomment-2459621809
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removing `test-pkgs` seems like it creates a cycle in `freshBootstrapTools.test-pkgs` as shown by:
```
nix-instantiate  --eval --strict -E '(import ./pkgs/top-level/release-attrpaths-superset.nix { }).paths'  
```

restored in https://github.com/NixOS/nixpkgs/pull/354004
