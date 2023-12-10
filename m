From: "hgmich" <hgmich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Sun, 10 Dec 2023 16:54:39 +0000
Message-ID: <272967.c1849019367@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1849019367
X-GitHub-Login: hgmich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having manually overlaid gerbil 0.18.1, I tried setting `GERBIL_HOME` but to no avail:

```console
bash-5.2$ gerbil clean
... clean current package
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/lib/cepheus/hello/lib.ssi
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/lib/static/cepheus__hello__lib.scm
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
... remove /Users/cepheus/projects/gerbil/hello-world/.gerbil/lib/static/cepheus__hello__main.scm
bash-5.2$ export GERBIL_HOME=/nix/store/1gfzg7flyyzn0f2k076v0h2g18ms89n4-gerbil-0.18.1/gerbil
bash-5.2$ gerbil build
... build in current directory
... compile hello/lib
... compile hello/main
... compile exe hello/main -> /Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello
/tmp/gxc.1702226939.381606/cepheus__hello__main.scm:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.scmx:
/tmp/gxc.1702226939.381606/cepheus__hello__main.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello.c:
/Users/cepheus/projects/gerbil/hello-world/.gerbil/bin/hello_.c:
bash-5.2$ otool -L .gerbil/bin/hello
.gerbil/bin/hello:
        /private/tmp/nix-build-gerbil-0.18.1.drv-1/source/build/lib/libgerbil.so (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/1gfzg7flyyzn0f2k076v0h2g18ms89n4-gerbil-0.18.1/gerbil/v0.18.1/lib/libgambit.dylib (compatibility version 0.0.0, current version 0.0.0)
        /nix/store/a377d66g1rgsd4vkzxdhkza5g55fkmky-zlib-1.3/lib/libz.dylib (compatibility version 1.0.0, current version 1.3.0)
        /nix/store/16ccmy0kylpjgnplh0rkyx4az3gzy5rj-openssl-3.0.12/lib/libssl.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/16ccmy0kylpjgnplh0rkyx4az3gzy5rj-openssl-3.0.12/lib/libcrypto.3.dylib (compatibility version 3.0.0, current version 3.0.0)
        /nix/store/cbs4djx36kk5h04fn91p51wprmlapbsr-sqlite-3.43.2/lib/libsqlite3.0.dylib (compatibility version 9.0.0, current version 9.6.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1292.60.1)
```
