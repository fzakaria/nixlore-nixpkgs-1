From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Tue, 13 Aug 2024 12:26:24 +0000
Message-ID: <334286.c2286131096@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2286131096
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like you're using nixfmt classic, not the RFC styled one. If you enter the `nix-shell` (which the error does mention btw :P), you'll have the right pinned version available.

@infinisil Ah indeed, that fixed it. The new formatting is good!

I had run

```sh
NIX_PATH=nixpkgs=. nix-shell -p nixfmt
```

which brought me `nixfmt-0.6.0` while to get `nixfmt-unstable-2024-07-12` one needs to run just

```
NIX_PATH=nixpkgs=. nix-shell
```

in the top-level of nixpkgs.

I didn't get that

```
Please run the following in `nix-shell`:
```

means to literally run `nix-shell` -- I had thought it meant to use `nix-shell` to obtain `nixfmt` (that is, via `-p`).

It might make sense to make that message even clearer to avoid the confusion.
