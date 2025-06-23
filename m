From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `override` + `callPackages` behavior is inconsistent?
Date: Mon, 23 Jun 2025 18:39:19 +0000
Message-ID: <417893.c2997572409@nixpkgs.nixlore.dev>
In-Reply-To: <417893@nixpkgs.nixlore.dev>
References: <417893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417893#issuecomment-2997572409
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is in all-packages.nix, which has this line:

```
importNpmLock = callPackages ../build-support/node/import-npm-lock { };
```

This means every attribute of `importNpmLock` will get an override function with the arguments of the `build-support/node/import-npm-lock/default.nix` file, which is what we see here. Clearly, the intent of that is to have *this* override interface for `importNpmLock` and `buildNodeModules` - but it makes no sense for the two inherited hooks.

I wonder whether `callPackages` could be smart enough to only make attributes overrideable, which are *not overrideable already*?

Related: #417818, where I recently removed some `callPackage` inside `callPackages`, which would have been affected by such a change. There might be more, though, I only looked at cases where the `callPackage` was using a function without arguments.
