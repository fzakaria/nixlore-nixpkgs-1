From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guymager: init at 0.8.13
Date: Sat, 09 Nov 2024 06:51:04 +0000
Message-ID: <278529.rc1835292946@nixpkgs.nixlore.dev>
In-Reply-To: <278529.rc1834932301@nixpkgs.nixlore.dev>
References: <278529@nixpkgs.nixlore.dev> <278529.rc1834932301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278529#discussion_r1835292946
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguytools/package.nix b/pkgs/by-name/li/libguytools/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Small programming toolbox";
> +    mainProgram = "libguytools";
> +    homepage = "https://libguytools.sourceforge.io";
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.unix;

looks like its broken on darwin anyway
```
error: builder for '/nix/store/sn4lpclhdid87q30g0dlyvbwjkr0a3ns-libguytools-2.1.0.drv' failed with exit code 2;
       last 25 log lines:
       >       (*ToolSignalLocal.pLogFn)(Error, pthread_self(), pFileName, pFunctionName, LineNr, pFormat, VaList);
       >                                        ^~~~~~~~~~~~~~
       > toolsignal.cpp:271:20: error: incompatible pointer to integer conversion assigning to 'unsigned long long' from 'pthread_t _Nonnull' (aka '_opaque_pthread_t *')
       >       *pThreadId = pthread_self();
       >                    ^~~~~~~~~~~~~~
       > 2 errors generated.
       > make: *** [Makefile:421: toolsignal.o] Error 1
       > make: *** Waiting for unfinished jobs....
       > toolsysinfo.cpp:40:10: fatal error: 'linux/if.h' file not found
       > #include <linux/if.h>
       >          ^~~~~~~~~~~~
       > toollog.cpp:116:87: error: cast from pointer to smaller type 'unsigned int' loses information
       >       wr += (size_t) snprintf (&LogLineHeader[wr], sizeof(LogLineHeader)-wr, "%08X ", (unsigned int)pthread_self());
       >                                                                                       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > toollog.cpp:130:18: error: use of undeclared identifier 'fopen64'; did you mean 'fopen'?
       >          pFile = fopen64 (pLogFilename, "a");
       >                  ^~~~~~~
       >                  fopen
       > /nix/store/lq1j6jzsd0av6cm3yd9fxkjbw1mj2991-apple-sdk-10.14.6/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:153:7: note: 'fopen' declared here
       > FILE    *fopen(const char * __restrict __filename, const char * __restrict __mode) __DARWIN_ALIAS_STARTING(__MAC_10_6, __IPHONE_2_0, __DARWIN_ALIAS(fopen));
       >          ^
       > 1 error generated.
       > make: *** [Makefile:415: toolsysinfo.o] Error 1
       > 2 errors generated.
       > make: *** [Makefile:404: toollog.o] Error 1
       For full logs, run 'nix-store -l /nix/store/sn4lpclhdid87q30g0dlyvbwjkr0a3ns-libguytools-2.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/cpccgqf4yzaihq4v0bmmc98icdalyr55-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/278529

--------- Report for 'x86_64-darwin' ---------
1 package marked as broken and skipped:
guymager

1 package failed to build:
libguytools
```
maybe easier to just mark is as broken on darwin, file an issue upstream
