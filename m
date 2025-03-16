From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 16 Mar 2025 10:47:16 +0000
Message-ID: <386513.rc1997557110@nixpkgs.nixlore.dev>
In-Reply-To: <386513.patch.e1e072bf0395@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.patch.e1e072bf0395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1997557110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -455,7 +455,7 @@ let
>          lib.mapAttrs
>            (
>              name: value:
> -            lib.throwIf (finalAttrs.doInstallCheck && attrs.${name} == [ ])

In `python3Packages.pytestCheckHook: support enabledTestPaths ` the doInstallCheck condition is introduced, and later removed in `pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers`. I don't understand why.

Also, this change is all of the latter commit. I don't understand why the removal of that condition "support[s] inclusion and exclusion of path globs, test items, keywords, and markers".. - did you not already add support for that in all the commits before?

Also, the error message still mentions `doInstallCheck`.

This is confusing.

---

My naive understanding is that you just want to throw an error when the user makes a mistake and:
- enables the check phase
- does not enable any tests

If that's true, then why remove the install check condition?
