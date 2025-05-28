From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings: init replaceString
Date: Wed, 28 May 2025 17:46:23 +0000
Message-ID: <411547.c2917136704@nixpkgs.nixlore.dev>
In-Reply-To: <411547@nixpkgs.nixlore.dev>
References: <411547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411547#issuecomment-2917136704
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, the user relevance of batching replacements is not having to worry about matches in replacements:
```
nix-repl> lib.replaceStrings ["a" "b"] ["b" "c"] "ab"                               
"bc"

nix-repl> lib.replaceString "b" "c" (lib.replaceString "a" "b" "ab")
"cc"
```

(That's besides performance perhaps)

I'd like to think that someone facing this problem would be inspired to think about what those list literals are for, but that seems like a questionable effect to hope for.

Not enough to oppose this. It is annoying to type, fwiw.
