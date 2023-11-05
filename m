From: "aehlig" <aehlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: 1.2.1 -> 1.2.2
Date: Sun, 05 Nov 2023 09:52:58 +0000
Message-ID: <264198.c1793676697@nixpkgs.nixlore.dev>
In-Reply-To: <264198@nixpkgs.nixlore.dev>
References: <264198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264198#issuecomment-1793676697
X-GitHub-Login: aehlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevertheless, I could reconstruct the very same error that @Ma27 reported (with the same obtained hash).
```
trying https://github.com/just-buildsystem/justbuild/archive/v1.2.2.tar.gz
copying path '/nix/store/h8d2j0prdf7pnpgyrgkxrrbfwnmxbq6y-binutils-wrapper-2.40' from 'https://cache.nixos.org'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  731k    0  731k    0     0   579k      0 --:--:--  0:00:01 --:--:-- 2532k
unpacking source archive /build/v1.2.2.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/h9m8ghs2snqx7m39cl14c4lzzzq8h16q-source.drv':
         specified: sha256-R7+R4CYVBpj5fzbjvwMxy0kXJehN7mCQdpWEgW4qCvY=
            got:    sha256-2gW/GCGc1+0znJ1UqoJJ/rTAOciSZGuEymTWgYyrOTk=
error: 1 dependencies of derivation '/nix/store/2ybvmq2dn7df5zrdq0cksv532ip2mlh8-justbuild-1.2.2.drv' failed to build
```

Following the fetch, `curl -Lv --output /tmp/v1.2.2.tar.gz https://github.com/just-buildsystem/justbuild/archive/v1.2.2.tar.gz` shows a redirect to `https://codeload.github.com/just-buildsystem/justbuild/tar.gz/refs/tags/v1.2.2` and there the file is served with `content-disposition: attachment; filename=justbuild-1.2.2.tar.gz`. This content disposition is new, as far as I remember; however, I don't see how this should influence the resulting hash. Nevertheless, when I manually change the hash to the reported one, I can successfully build and get a working `just` binary. @clkamp Maybe the hash was wrong in the first place?
