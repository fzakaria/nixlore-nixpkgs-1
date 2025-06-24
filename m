From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.192 -> 0.193
Date: Tue, 24 Jun 2025 04:53:31 +0000
Message-ID: <402441.c2998801624@nixpkgs.nixlore.dev>
In-Reply-To: <402441@nixpkgs.nixlore.dev>
References: <402441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402441#issuecomment-2998801624
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a reasonable workaround: build out of source tree to avoid `-I .` with:

```nix
preConfigure = ''
  mkdir build-tree
  cd build-tree
'';
configureScript = "../configure";
```

Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/419451
