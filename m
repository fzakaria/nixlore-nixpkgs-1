From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix eval related to `with lib;` removal
Date: Wed, 04 Sep 2024 00:42:23 +0000
Message-ID: <339356.c2327694016@nixpkgs.nixlore.dev>
In-Reply-To: <339356@nixpkgs.nixlore.dev>
References: <339356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339356#issuecomment-2327694016
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all of these fixes are not actually breaking.

These symbols are in the Nix prelude, are available without any import, and also happen to be available from `lib`:

1. `map`
2. `removeAttrs`

These symbols are in the Nix prelude, are available without any import, and are **not** available in `lib`:

1. `abort`
2. `baseNameOf`
3. `break`
4. `builtins`
5. `derivation`
6. `derivationStrict`
7. `dirOf`
8. `false`
9. `fetchGit`
10. `fetchMercurial`
11. `fetchTarball`
12. `fetchTree`
13. `fromTOML`
14. `import`
15. `isNull`
16. `null`
17. `placeholder`
18. `scopedImport`
19. `throw`
20. `toString`
21. `true`
