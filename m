From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: announce removal of `buildFlags` and `buildFlagsArray`
Date: Tue, 09 Jan 2024 06:12:37 +0000
Message-ID: <279391.c1882469004@nixpkgs.nixlore.dev>
In-Reply-To: <279391@nixpkgs.nixlore.dev>
References: <279391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279391#issuecomment-1882469004
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought a bit about the test skipping pattern 

```nix
"-skip=${builtins.concatStringsSep "|" skippedTests}"
```

maybe a more precise and still simple pattern would look like this

```nix
"-skip=^${builtins.concatStringsSep "$|^" skippedTests}$"
```
This will ensure exact matches while also working when excluding sub tests.

Somewhere I have spotted 

```nix
"-skip=^(${builtins.concatStringsSep "|" skippedTests})$"
```

which won't work when excluding sub tests (`TestA/SubTestB`) because of the slash handling (I guess).
