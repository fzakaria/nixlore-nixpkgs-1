From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 12:43:23 +0000
Message-ID: <331355.c2262947382@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2262947382
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we [used `callPackage`] and add `pname ? "nexusmods-app"` to the package?

I considered adding a `pname` argument to the package but wasn't sure if that was the "done thing" instead of using `overrideAttrs`. I agree that chaining both `override` and `overrideAttrs` is kinda messy though!

Is it better to use `callPackage` or `override` for package variants? I'd assumed the latter was preferred.

> I think we can drop `pkgs.` since there's a `with pkgs;` at the top

Thanks, I didn't spot that!

> Should we use `_7zz-rar` instead of doing the override?  If rar support is what we're looking for, then I think it matches the intent better.  Imagine there's an alternate implementation of 7zz with rar support in the future.

Yes, I think so. I don't think either me or @l0b0 spotted that package when initially adding nexusmods-app.

Should `nexusmods-app-unfree` be renamed `nexusmods-app-rar` in line with that? We probably wouldn't need an alias for very long given how new the package is.
