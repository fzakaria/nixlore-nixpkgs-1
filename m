From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: all rPackages which `requireX` on Darwin platforms (MacOS)
Date: Tue, 12 Nov 2024 20:17:05 +0000
Message-ID: <319189.c2471494146@nixpkgs.nixlore.dev>
In-Reply-To: <319189@nixpkgs.nixlore.dev>
References: <319189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319189#issuecomment-2471494146
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So at first I tried this:

```
stdenv.mkDerivation ({
  buildInputs = buildInputs ++ [R gettext] ++
                lib.optionals (requireX && stdenv.hostPlatform.isLinux) [util-linux xvfb-run] ++
                lib.optionals stdenv.hostPlatform.isDarwin [Cocoa Foundation gfortran libiconv] ++
                lib.optionals (requireX && stdenv.hostPlatform.isDarwin) [xquartz];

```

However, this would then result in the following error:

```
       last 25 log lines:
       >                         unw_strerror(ret), ret);
       >                         ^
       > backtrace.c:87:25: warning: format specifies type 'char *' but the argument has type 'int' [-Wformat]
       >                         unw_strerror(ret), ret);
       >                         ^~~~~~~~~~~~~~~~~
       > backtrace.c:106:57: error: call to undeclared function 'unw_strerror'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
       >             ErrorFSigSafe("unw_step failed: %s [%d]\n", unw_strerror(ret), ret);
       >                                                         ^
       > backtrace.c:106:57: warning: format specifies type 'char *' but the argument has type 'int' [-Wformat]
       >             ErrorFSigSafe("unw_step failed: %s [%d]\n", unw_strerror(ret), ret);
       >                                             ~~          ^~~~~~~~~~~~~~~~~
       >                                             %d
       > 5 warnings and 6 errors generated.
       > make[1]: *** [Makefile:699: backtrace.lo] Error 1
       > make[1]: *** Attente des tâches non terminées....
       > io.c:565:33: warning: mixing declarations and code is incompatible with standards before C99 [-Wdeclaration-after-statement]
       >     register ConnectionInputPtr oci = oc->input;
       >                                 ^
       > client.c:171:13: warning: mixing declarations and code is incompatible with standards before C99 [-Wdeclaration-after-statement]
       >         int mib[3];
       >             ^
       > 1 warning generated.
       > 1 warning generated.
       > make[1] : on quitte le répertoire « /private/tmp/nix-build-xorg-server-21.1.13.drv-1/xorg-server-21.1.13/os »
       > make: *** [Makefile:792: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/2cn2vzyvnj7sgwzgrqc7ynk9zi7csi9p-xorg-server-21.1.13.drv'.
error: 1 dependencies of derivation '/nix/store/nl4r9q2fa9wg43qirpq3y4yhd59nv1qh-xorg-server-21.1.13.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m5frjac15pqawd7p0lnvxn9xqw4m8nzr-xquartz-21.1.13.drv' failed to build
```

It turns out that installing XQuartz from nixpkgs is a two step process, as explained in its expression: https://github.com/NixOS/nixpkgs/blob/9256f7c71a195ebe7a218043d9f93390d49e6884/pkgs/servers/x11/xquartz/default.nix#L23

So instead, I tried to only install xvfb for Linux, and not for Darwin, so that these packages are not marked as broken:

```
stdenv.mkDerivation ({
  buildInputs = buildInputs ++ [R gettext] ++
                lib.optionals (requireX && stdenv.hostPlatform.isLinux) [util-linux xvfb-run] ++
                lib.optionals stdenv.hostPlatform.isDarwin [Cocoa Foundation gfortran libiconv];
```

And then I tried installing xquartz using the instructions, but when using `xquartz-install` here is what I got:

```
macbruno@MacBookAir nixpkgs % xquartz-install     
Warning: Expecting a LaunchDaemons path since the command was ran as root. Got LaunchAgents instead.
`launchctl bootstrap` is a recommended alternative.
Load failed: 5: Input/output error
Try running `launchctl bootstrap` as root for richer errors.
Load failed: 5: Input/output error
Try running `launchctl bootstrap` as root for richer errors.
```

Tried googling for a bit, no idea what that is. I figured that if xquartz was installed before tried to build a package that relied on X, it could work. But it doesn’t seem to be as simple.
