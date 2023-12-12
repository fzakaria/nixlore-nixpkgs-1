From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Tue, 12 Dec 2023 04:59:43 +0000
Message-ID: <272967.c1851303426@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1851303426
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a bit more investigation, it seems that the soname of `libgerbil.so` is this path; per [this hint in the stdenv platform docs][darwin-soname] it seems that it can be fixed by using `install_name_tool -id` to change the soname to the final path. I'm rebuilding gerbil now using the vendored builder to see if this fixes it; if it does I'll turn it into a proper PR.

Edit: I've confirmed that fixing the soname of `libgerbil.so` this way does indeed fix all build outputs from `gerbil build`, by changing the `postInstall` script:

```nix
  installPhase = ''
    runHook preInstall
    mkdir -p $out/gerbil $out/bin
    ./install.sh
    (cd $out/bin ; ln -s ../gerbil/bin/* .)
    runHook postInstall
  '' + lib.optionalString stdenv.isDarwin ''
    libgerbil="$(realpath "$out/gerbil/lib/libgerbil.so")"
    install_name_tool -id "$libgerbil" "$libgerbil"
  '';
```

This gives these results:

```console
bash-5.2$ gerbil clean
... clean current package
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/lib/cepheus/hello/lib.ssi
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/lib/static/cepheus__hello__lib.scm
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/lib/static/cepheus__hello__main.scm
bash-5.2$ gerbil build
... build in current directory
... compile hello/lib
... compile hello/main
... compile exe hello/main -> /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
/tmp/gxc.1702359880.664192/cepheus__hello__main.scm:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.scmx:
/tmp/gxc.1702359880.664192/cepheus__hello__main.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello_.c:
bash-5.2$ otool -L .gerbil/bin/hello
.gerbil/bin/hello:
        /nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/gerbil/v0.18.1/lib/libgerbil.so (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/hvdcfh7ipwsky5mv8j904ks5pjvfa9lf-gerbil-0.18.1/gerbil/v0.18.1/lib/libgambit.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/a377d66g1rgsd4vkzxdhkza5g55fkmky-zlib-1.3/lib/libz.dylib (compatibility version 1.0.0, current version 1.3.0)
        /nix/store/16ccmy0kylpjgnplh0rkyx4az3gzy5rj-openssl-3.0.12/lib/libssl.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/16ccmy0kylpjgnplh0rkyx4az3gzy5rj-openssl-3.0.12/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/cbs4djx36kk5h04fn91p51wprmlapbsr-sqlite-3.43.2/lib/libsqlite3.0.dylib (compatibility version 9.0.0, current version 9.6.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
bash-5.2$ gerbil env hello
*** ERROR -- 
*** ERROR IN ? [Error]: Implement me!
--- continuation backtrace:
0  error                                                                              
*** ERROR IN std/misc/process#run-process__% -- 
*** ERROR IN "misc/process.ss"@28.35 [ProcessError]: process exited with non-zero status
--- irritants: "hello" 17920 (path: "hello" arguments: () environment: #f directory: #f stdin-redirection: #f stdout-redirection: #f stderr-redirection: #f pseudo-terminal: #f show-console: #f) 
--- continuation backtrace:
0  raise                                                                              
1  std/misc/process#run-process__%                                                                                                                                       ((if (let () (declare (not safe)) (procedure? _check-status555844_)) _check-status5...
```

If you're happy with this approach I'll open a PR with these changes.

[darwin-soname]: https://github.com/NixOS/nixpkgs/blob/23959be581c8adf54bc76a23d742ba3e51bdbcc9/doc/stdenv/platform-notes.chapter.md?plain=1#L19
