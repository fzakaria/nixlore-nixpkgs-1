From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: use finalAttrs and fix version overriding
Date: Mon, 21 Apr 2025 09:27:53 +0000
Message-ID: <400457.c2818029521@nixpkgs.nixlore.dev>
In-Reply-To: <400457@nixpkgs.nixlore.dev>
References: <400457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400457#issuecomment-2818029521
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why a fixed point function is being used as opposed to simply adding a `version`  argument to the package.

AFAIK, there are multiple reasons:
1. This is a not a practice adopted widely in `nixpkgs`
2. Adding a parameter will require adding one (or multiple) `hash` parameters too 

> I don't even understand how this would actually be used to change the version. A package argument could be changed with `override` or `callPackage`; how would this be used?

It would be used as such:

```nix
ollama' = ollama.overrideAttrs (oldAttrs: {
  # Change what you want in here, and you have access to the current attributes through `oldAttrs` if needed.
});
```
