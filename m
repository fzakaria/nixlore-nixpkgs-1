From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update i686-unknown-linux-gnu bootstrap-files
Date: Mon, 29 Jan 2024 10:12:40 +0000
Message-ID: <284542.c1914371268@nixpkgs.nixlore.dev>
In-Reply-To: <284542@nixpkgs.nixlore.dev>
References: <284542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284542#issuecomment-1914371268
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval seems to have failed tor a `nix-2.3` own testsuite flake:

```
ran test tests/add.sh... [FAIL]
    ++ nix-store --add ./dummy
    + path1=/build/nix-test/add/store/g1qxg63zbanhv79ibby90311521d4237-dummy
    + echo /build/nix-test/add/store/g1qxg63zbanhv79ibby90311521d4237-dummy
    /build/nix-test/add/store/g1qxg63zbanhv79ibby90311521d4237-dummy
    ++ nix-store --add-fixed sha256 --recursive ./dummy
    + path2=/build/nix-test/add/store/n7knm3rma6fckrfwkx2vkiql3d1rgs1i-dummy
    + echo /build/nix-test/add/store/n7knm3rma6fckrfwkx2vkiql3d1rgs1i-dummy
    /build/nix-test/add/store/n7knm3rma6fckrfwkx2vkiql3d1rgs1i-dummy
    + test /build/nix-test/add/store/g1qxg63zbanhv79ibby90311521d4237-dummy '!=' /build/nix-test/add/store/n7knm3rma6fckrfwkx2vkiql3d1rgs1i-dummy
    + echo 'nix-store --add and --add-fixed mismatch'
    nix-store --add and --add-fixed mismatch
    + exit 1
make: *** [mk/lib.mk:128: tests/add.sh.test] Error 1
make: *** Waiting for unfinished jobs....
...
error: builder for '/nix/store/9522170cyhvncr33dyvyll6bk8q9fba3-nix-2.3.17.drv' failed with exit code 2;
error: 1 dependencies of derivation '/nix/store/1fip0bz4mgjmsvjasi3zwngfck8ihm9v-nixpkgs-lib-tests-nix-2.3.17.drv' failed to build
```

Possibly due to racy test suite attempting to write to `./dummy` from multiple tests.
