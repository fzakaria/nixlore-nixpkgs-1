From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meson: use pyproject = true, use --replace-fail
Date: Mon, 14 Jul 2025 12:20:23 +0000
Message-ID: <424913.rc2204760754@nixpkgs.nixlore.dev>
In-Reply-To: <424913.rc2203525204@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev> <424913.rc2203525204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913#discussion_r2204760754
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -85,6 +85,8 @@ python3.pkgs.buildPythonApplication rec {
>      else
>        null;
>  
> +  build-system = [ python3.pkgs.setuptools ];

I have stayed up until like 4AM to try to get to the bottom of why splicing is weird and found some interesting things:

For some reason python hooks are not spliced:
https://github.com/NixOS/nixpkgs/blob/b125d87d5b6473acc534c46f06cc0c835c595452/pkgs/development/interpreters/python/passthrufun.nix#L78

And because hooks don't have a prefix even if buildPlatform!=hostPlatform it is very hard to notice.

So if you go back to how meson was before this PR and look at the build closure of the meson drv you're gonna see `/nix/store/pj9qkidq1kbfdwsslnqiaimmr6yc4wgb-setuptools-build-hook.drv` which is secretly NOT taken from buildPackages, and because it's not from buildPackages, it's using the wrong `setuptools`!.

(I really recommend using `nix-tree`, it's was very helpful for debugging this).

And this happens with both `python3.pkgs.buildPython*` `python3Packages.buildPython*` and using `python3Packages.callPackage` and using `buildPython*` through that.

So I guess maybe it's intended? BUT:

What I found really weird is that this non-splicing thing DOESN'T happen if you use the top level splicing logic directly:

If you add `setuptoolsBuildHook` into `nativeBuildInputs` of a package using `python3Packages.callPackage` (e.g. everything in pkgs/development/python-modules)` it's not going to get spliced, as "expected".

However, if you add `python3Packages.setuptoolsBuildHook` into `nativeBuildInputs` of a derivation that's using the normal top level `pkgs.callPackage`, it's gonna get spliced! 

Why is there a difference? I have no idea.
Why is splicing disabled in the first place for hooks? I don't know.

Note:
I believe the splicing of python hooks has been disabled right from the start:
https://github.com/NixOS/nixpkgs/pull/104201/

---

So going back around:

Currently, before this PR, we're using the wrong setuptools. Apparently intentionally... Don't ask me why.

So which change should I do:

If we use `python3.pkgs.setuptools`, the splicing is broken (because `python3.pkgs` is weird for some reason)
If we refactor to use `python3Packages` and I use `python3Packages.setuptools`, the splicing happens.

However, even if setuptools is spliced correctly when using `python3Packages.setuptools`, there are still some hooks being used automatically that are unspliced, pulling in the wrong(?) type of package.
