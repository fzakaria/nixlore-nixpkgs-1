From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: rework, clean up, and document the cursed symlink hack
Date: Sat, 08 Feb 2025 08:51:41 +0000
Message-ID: <378569.c2644728717@nixpkgs.nixlore.dev>
In-Reply-To: <378569@nixpkgs.nixlore.dev>
References: <378569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378569#issuecomment-2644728717
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says c1907fbbf03ca1b775e7391073a1c55872c9d33d `gcc: rework, clean up, and document the cursed symlink hack` broke `libgccjit` build on `staging` as:

```
$ nix build --no-link -f. -L libgccjit
...
@nix { "action": "setPhase", "phase": "installPhase" }
Creating compatibility symlink: lib -> /nix/store/9pi82l0ipx1mr5kcci8gcym5vf6pgv4y-libgccjit-14-20241116/lib32
Creating compatibility symlink: lib -> /nix/store/9pi82l0ipx1mr5kcci8gcym5vf6pgv4y-libgccjit-14-20241116/lib32
ln: failed to create symbolic link '/nix/store/9pi82l0ipx1mr5kcci8gcym5vf6pgv4y-libgccjit-14-20241116/lib32': File exists
```
