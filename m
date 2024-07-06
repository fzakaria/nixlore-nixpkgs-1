From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/utils: introduce genJqStructuredSecretsReplacementSnippet, deprecate genJqSecretsReplacementSnippet
Date: Sat, 06 Jul 2024 05:11:05 +0000
Message-ID: <324955.c2211645625@nixpkgs.nixlore.dev>
In-Reply-To: <324955@nixpkgs.nixlore.dev>
References: <324955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324955#issuecomment-2211645625
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: the old implementation can be viewed here:
- https://github.com/linj-fork/nixpkgs/commit/091a79037dab367ab7214bf37a8fa72883e815b8
- https://github.com/linj-fork/nixpkgs/commit/a705ef956f5998965684963c8bc89164902793f6

---

> We usually add a new function in this case and guide users to use this function in the documentation

Could you provide some precedents?

> Changing the current behavior seems less ideal.

Providing two slightly different functions is also not good.

To be clear, there is no **implicit** behavior change.  Out-of-tree usage of genJqSecretsReplacementSnippet will fail to eval **without damaging running systems**. With a post in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574 , I consider the situation good enough.

The current somewhat mysterious error message "error: cannot coerce a function to a string" can be improved at the cost of worse interface of genJqSecretsReplacementSnippet:  we decrease the number of parameters by move some parameters into the newly added attribute set like this

```nix
genJqSecretsReplacementSnippet' = attr: { set, output, quote ? false }:
```

Then the error message becomes more clear

```console
error: function 'genJqSecretsReplacementSnippet'' called without required argument 'set'

       at /path/to/nixpkgs/nixos/lib/utils.nix:215:43:

          214|   # attr which identifies the secret to be changed.
          215|   genJqSecretsReplacementSnippet' = attr: { set, output, quote ? false }:
             |                                           ^
          216|     let
```
