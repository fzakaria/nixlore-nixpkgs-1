From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Thu, 26 Sep 2024 12:39:25 +0000
Message-ID: <327982.c2376840478@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2376840478
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I successfully built it. Now there are only some small problems (multi language support). I'll open a PR later.
> 
> I need help for multi locale support. With my latest [drv](https://github.com/Zh40Le1ZOOB/nixpkgs/tree/72a6b5e20dbc8b3fb55b846ad9453d6ad9e2fa2e/pkgs/by-name/ze/zen-browser), Zen Browser can be build successfully and install correctly, but doesn't support any locale than en_US. By looking at Zen's CI Workflow code and Surfer's source code, I found that Surfer may merges locales in `package` command.
> 
> ```ts
> // Merge language packs
> for (const locale of await getLocales()) {
>   const arguments_ = ["build", `merge-${locale}`]
> 
>   log.info(
>     `Packaging \`${config.binaryName}\` with args ${JSON.stringify(
>       arguments_.slice(1, 0)
>     )}...`
>   )
> 
>   await dispatch(machPath, arguments_, ENGINE_DIR, true)
> }
> ```
> 
> https://github.com/zen-browser/surfer/blob/main/src/commands/package.ts#L63-L74
> 
> But when I run `surfer package` in derivation, Mach reports error below.
> 
> ```
> 00:00:24 Error running mach:
> 00:00:24     mach build merge-ar
> 00:00:24 The error occurred in the implementation of the invoked mach command.
> 00:00:24 This should never occur and is likely a bug in the implementation of that
> 00:00:24 command.
> 00:00:24 You can invoke ``./mach busted`` to check if this issue is already on file. If it
> 00:00:24 isn't, please use ``./mach busted file build`` to report it. If ``./mach busted`` is
> 00:00:24 misbehaving, you can also inspect the dependencies of bug 1543241.
> 00:00:24 If filing a bug, please include the full output of mach, including this error
> 00:00:24 message.
> 00:00:24 The details of the failure are as follows:
> 00:00:24 Exception: Cannot specify targets (['merge-ar']) in MOZ_PGO=1 builds
> 00:00:24   File "/build/source/engine/python/mozbuild/mozbuild/build_commands.py", line 173, in build
> 00:00:24     raise Exception("Cannot specify targets (%s) in MOZ_PGO=1 builds" % what)
> ```
> 
> `MOZ_PGO=1` has been written in Zen's [build config](https://github.com/zen-browser/desktop/blob/1.0.1-a.5/configs/linux/mozconfig#L30), but Zen's CI doesn't fail.

Firefox's source code docs already mentioned [`l10n-merge`](https://firefox-source-docs.mozilla.org/build/buildsystem/locales.html#l10n-merge), but why drv gots errors while Zen's CI success?
