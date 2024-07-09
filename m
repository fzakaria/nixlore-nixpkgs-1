From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db4: fix pthread configure detection
Date: Tue, 09 Jul 2024 22:11:21 +0000
Message-ID: <324471.c2218817750@nixpkgs.nixlore.dev>
In-Reply-To: <324471@nixpkgs.nixlore.dev>
References: <324471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324471#issuecomment-2218817750
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this is also needed to fix compiling with gcc14.

```
nix-build -E 'with import ./.{}; db4.override { stdenv = gcc14Stdenv; }'
```

fails the same way as if using `clangStdenv`
