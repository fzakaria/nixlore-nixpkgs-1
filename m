From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types: chore use consistent payload form
Date: Tue, 10 Dec 2024 18:56:44 +0000
Message-ID: <363565.c2532622934@nixpkgs.nixlore.dev>
In-Reply-To: <363565@nixpkgs.nixlore.dev>
References: <363565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363565#issuecomment-2532622934
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mergeEnums` is a use-case that this PR broke:

https://github.com/catppuccin/nix/blob/a817009ebfd2cca7f70a77884e5098d0a8c83f8e/modules/lib/default.nix#L133-L137
https://github.com/catppuccin/nix/blob/a817009ebfd2cca7f70a77884e5098d0a8c83f8e/modules/home-manager/cursor.nix#L12

Fix is:

```diff
-mergeEnums = a: b: lib.types.enum (a.functor.binOp a.functor.payload b.functor.payload);
+mergeEnums = a: b: lib.types.enum (a.functor.binOp a.functor.payload b.functor.payload).values;
```
