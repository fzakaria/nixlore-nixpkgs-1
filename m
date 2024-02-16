From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Fri, 16 Feb 2024 23:18:27 +0000
Message-ID: <288841.c1949470997@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1949470997
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I also tried the builder on a different package `serve-d` (an LSP for dlang) and it worked almost perfectly. The only issue I found was that it failed to get a hash for this zip:
```
nix-prefetch-url --unpack https://code.dlang.org/packages/dub/1.26.1.zip
```

There are two issues where the examples get the same error
- https://github.com/NixOS/nixpkgs/issues/107768
- https://github.com/NixOS/nixpkgs/issues/176225

It fails because of the `test/issue130-unicode-СНАЯАСТЕЯЅ` directory inside.
If I unzip it and then try to rezip it it gives a buffer overflow error. If I remove the that directory, I can zip it fine (and `nix-prefetch url --unpack` also works). 

So instead I manually added an entry to the `deps.nix` file and waited for nix to show me the right hash.
I haven't yet figured out a better solution than this, maybe someone knows how it could be improved.
