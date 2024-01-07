From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix build with libxml2 2.12
Date: Sun, 07 Jan 2024 20:12:23 +0000
Message-ID: <279418.c1880159175@nixpkgs.nixlore.dev>
In-Reply-To: <279418@nixpkgs.nixlore.dev>
References: <279418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279418#issuecomment-1880159175
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't you use this URL instead: https://github.com/MapServer/MapServer/commit/2c1d4f928b9657dbb4517ecbfc8cac30cc73ae9f.patch ?

This was my first attempt, but

```
    (fetchpatch {
      url = "https://github.com/MapServer/MapServer/commit/2c1d4f928b9657dbb4517ecbfc8cac30cc73ae9f.patch";
      hash = "sha256-Muar7NU7sQ/bhYF+Sg/JXOCNjpvOfIZw4YYgrjBb1N4=";
    })
```

failed on

```
Running phase: patchPhase
applying patch /nix/store/jhr0spcjk9y25jysrkxb460if8abadjn-2c1d4f928b9657dbb4517ecbfc8cac30cc73ae9f.patch
patching file mapows.c
Hunk #1 FAILED at 162.
1 out of 1 hunk FAILED -- saving rejects to file mapows.c.rej
patching file mapwcs.cpp
Hunk #1 FAILED at 383.
1 out of 1 hunk FAILED -- saving rejects to file mapwcs.cpp.rej
patching file mapwcs20.cpp
Hunk #1 FAILED at 1459.
1 out of 1 hunk FAILED -- saving rejects to file mapwcs20.cpp.rej
```

I am actually not sure why.
