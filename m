From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: export `class` inside `specialArgs`
Date: Tue, 01 Apr 2025 12:45:18 +0000
Message-ID: <395141.c2769240853@nixpkgs.nixlore.dev>
In-Reply-To: <395141@nixpkgs.nixlore.dev>
References: <395141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395141#issuecomment-2769240853
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer `specialArgs` in this case, because it allows use in `imports`, and would expect someone to want to write conditional imports based on this knowledge. I don't think it needs to be overridable.

> * collision with setting `_module.class`.

This won't be an error with a special arg. I don't know if users use that name, but maybe change to `specialArgs._class`?


> Needs some tests
> * conditionally import

A module like `{ _class, ... }: assert _class == "foo"; { }` could be used to check both the non-strictness of the module attrset in terms of `_class`, and assert the value in one go.

> Would be more consistent, since modules also have access to `options`

Like `configuration` objects:
```
nix-repl> (lib.evalModules { modules = []; class = "hi"; }).class
"hi"
```

In that regard `class` would be nicer than `_class`, but so far we've been consistently using `_` when we're sharing a namespace with user code, like in the `_class` module attribute. And not using it when we don't: the direct `evalModules` and `submoduleWith` interfaces.
