From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildPythonPackage: default enabledTestPaths = [ "." ]
Date: Tue, 15 Jul 2025 12:49:17 +0000
Message-ID: <425191.c3073473247@nixpkgs.nixlore.dev>
In-Reply-To: <425191@nixpkgs.nixlore.dev>
References: <425191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425191#issuecomment-3073473247
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if we remove null, it would still need to be:
> 
> ```
> enabledTestPaths = prev.enabledTestPaths or [ "." ] ++ [ my stuff ] 
> ```
> 
> Which might not be too bad, but I'm not sure about the practicability. It's certainly unintuitive.

To me, personally, I actually find it _more_ intuitive that `prev` would not contain an `enabledTestPaths` attr of one was not specified when creating the package.

I usually conceptualise `prev` as "the previous arguments to `mkDerivation` (or whatever builder, `buildPythonPackage` in this case). Therefore if that argument was previously not specified, I wouldn't expect it to magically exist in `prev`.

That said, I can see how the attr being missing having a default behaviour (being equivalent to `["."]`) would be confusing...

One issue with this proposal is it makes it impossible for the override to explicitly _not_ include `"."` in the list.

Would it make sense to have a separate attr like `enableCwdTestPath` that defaults to true when missing?

That way `.` is always included no matter what `enabledTestPaths` is set to, but can be separately disabled using `enableCwdTestPath` (or whatever it ends up being named).
