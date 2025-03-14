From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 2 symlink 2 hack
Date: Fri, 14 Mar 2025 00:26:44 +0000
Message-ID: <380325.c2722997446@nixpkgs.nixlore.dev>
In-Reply-To: <380325@nixpkgs.nixlore.dev>
References: <380325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380325#issuecomment-2722997446
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 5e2e98f3b71f1b7e0168e5c071bc9dff029287cb `gcc: document, clean up, undangle install symlink hacks` broke `claws-mail` build in `master` as https://hydra.nixos.org/build/292052276:

```
/nix/store/kmfzghfpqmfl98mgx802994q58vys2bf-gnused-4.9/bin/sed: can't read /nix/store/yxci1m17spdrd2a428rgwzzk2np18j9m-gcc-14-20241116-lib/lib/../lib64/libstdc++.la: No such file or directory
libtool:   error: '/nix/store/yxci1m17spdrd2a428rgwzzk2np18j9m-gcc-14-20241116-lib/lib/../lib64/libstdc++.la' is not a valid libtool archive
```

It fails both on `aarch64-linux` and `x86_64-linux`.
