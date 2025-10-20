From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 20 Oct 2025 03:29:58 +0000
Message-ID: <422272.c3420413219@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3420413219
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki 

>  Even before this PR either was already broken on recursive types

For the description, yeah, which is why any recursive types have to override that. nixpkgs already has a bunch of definitions of recursive types and they all override the description. I don't really see any alternative to this for recursive types, you _must_ provide a description no matter how you construct it because any automatically-constructed description will be infinite.

And I'm not sure why you said "Even before this PR", as this PR doesn't introduce any new brokenness. It restricts the `getSubOptions` implementation to recurse only when it's provably safe to do so; any infinite type that's actually usable in practice requires some sort of container type, such as a `listOf` or `attrsOf`, and so we can have `either` recurse as long as it stops on one of those. But since we can't actually say "stop on those two", we can only control the next step after the `either`, that's why I went with the current implementation of recursing only into another `either` (which means we're still controlling the recursion) or into `submodule`. And you cannot construct a recursive type with just `either` and `submodule` without also requiring an infinitely-sized value (and recursing infinitely to check that value's type), so that's fine.

> Some ideas how to solve this problem: Add something like a `docsModel` / `docsType` which requires to be finite and is provided through the interface while creating the type?

Can you please explain what you mean by this? Please bear in mind the actual thing this PR aims to solve is submodules that are currently being omitted from documentation because they're part of _finite_ types that use `either`. I did consider the idea that `either` should just unconditionally recurse and that any recursively-defined types need to break that recursion themselves, and it turns out that within nixpkgs alone there are 26 such types that all need to do something like

```diff
       type =
         let
           valueType =
             nullOr (oneOf [
               bool
               int
               float
               str
               path
               (attrsOf valueType)
               (listOf valueType)
             ])
             // {
               description = "JSON value";
+              getSubOptions = prefix: {};
+              getSubModules = null;
+              substSubModules = m: null;
             };
         in
         valueType;
```

That's a lot of recursive types to update just to make `either` recursive, plus any types defined outside of nixpkgs would break too.

The other option here is to say that any type that uses `either` and has submodules needs to instead use some other variant, some `either'` that does recurse, but that approach means we'll continue to have a lot of undocumented options as people just don't realize their submodules aren't getting documented properly.

I have considered introducing an unconditionally-recursive `either'` type just to fix the remaining options in the tor module that are still missing with this PR, but I haven't actually proposed that because I feel like if the tor module is the only module that actually has this problem, perhaps the tor module needs to have its own scoped solution (e.g. having the tor module define such an `either'` type itself).
