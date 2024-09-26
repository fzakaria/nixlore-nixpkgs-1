From: "HVinther" <HVinther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Thu, 26 Sep 2024 08:56:36 +0000
Message-ID: <344213.c2376357941@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2376357941
X-GitHub-Login: HVinther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't know because I can't reproduce the rgl segfault either.
>
> BTW, the X connection in --pure shell can be restored if you keep the display and xauthority variables. Like so: `nix-shell --pure --keep DISPLAY --keep XAUTHORITY -p 'radianWrapper.override{packages = [ rPackages.rgl ];}'`
>
> (or rWrapper)

I tried the nix-shell arguments proposed and loading rgl inside radian. This gave more traceback information than in R session, but segfault remains.
```
localhost:~> nix-shell --pure --keep DISPLAY --keep XAUTHORITY -p 'radianWrapper.override{packages = [ rPackages.rgl ];}'

[nix-shell:~]$ radian
R version 4.4.1 (2024-06-14) -- "Race for Your Life"
Platform: x86_64-pc-linux-gnu (64-bit)

r$> library(rgl)

 *** caught segfault ***
address 0x20, cause 'memory not mapped'

Traceback:
 1: rgl.init(initValue, onlyNULL)
 2: fun(libname, pkgname)
 3: doTryCatch(return(expr), name, parentenv, handler)
 4: tryCatchOne(expr, names, parentenv, handlers[[1L]])
 5: tryCatchList(expr, classes, parentenv, handlers)
 6: tryCatch(fun(libname, pkgname), error = identity)
 7: runHook(".onLoad", env, package.lib, package)
 8: loadNamespace(package, lib.loc)
 9: doTryCatch(return(expr), name, parentenv, handler)
10: tryCatchOne(expr, names, parentenv, handlers[[1L]])
11: tryCatchList(expr, classes, parentenv, handlers)
12: tryCatch({    attr(package, "LibPath") <- which.lib.loc    ns <- loadNamespace(package, lib.loc)    env <- attachNamespace(ns, pos = pos, deps, exclude, include.only)}, error = function(e) {    P <- if (!is.null(cc <- conditionCall(e)))         paste(" in", deparse(cc)[1L])    else ""    msg <- gettextf("package or namespace load failed for %s%s:\n %s",         sQuote(package), P, conditionMessage(e))    if (logical.return && !quietly)         message(paste("Error:", msg), domain = NA)    else stop(msg, call. = FALSE, domain = NA)})
13: library(rgl)

Possible actions:
1: abort (with core dump, if enabled)
2: normal R exit
3: exit R without saving workspace
4: exit R saving workspace

Selection:
```
