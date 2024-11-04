From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Mon, 04 Nov 2024 10:04:49 +0000
Message-ID: <352298.c2454277167@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2454277167
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compare the 2 derivations on `aarch64-darwin` and found `darwin.file_cmds` changed.

```
$ nix derivation show -f. haskellPackages.ghc.outPath > /tmp/a.json
$ git revert 63c7cab6d30ccb7cd1298ea66a1e1db6a42cbcfb
$ nix derivation show -f. haskellPackages.ghc.outPath > /tmp/b.json
```

```
$ nix path-info --recursive -f . darwin.file_cmds  
these 10 paths will be fetched (2.65 MiB download, 15.53 MiB unpacked):
  /nix/store/nqpj68jf53882pd7jfqxnq8ynqj9i1fb-copyfile-213
  /nix/store/ywh7i7ky6v4m15ij9qpyzd2vg1kfgvr1-file_cmds-448.0.3
  /nix/store/bysda9fvgzr3g9b7bv2rlx7fmxvh98ii-file_cmds-448.0.3-man
  /nix/store/r87kqv68c32nfh8lnsahcz8hmsy6wnbp-file_cmds-448.0.3-xattr
  /nix/store/w4rd08nw0jphz1fypb33cdslkaf7ycqd-gettext-0.21.1
  /nix/store/4aaf7c9hqfygvc4m73mc753k7jgz3aq0-less-668
  /nix/store/bc7rs136fxwlyq2088vd65ld8ih1qxm4-libutil-72
  /nix/store/44yi7ik2vm8cbirwmvbmbpzxk4ywxxw3-libxo-1.7.5
  /nix/store/2kqs3pw5chna80lnr0lr5pgl66qv62c4-removefile-75
  /nix/store/ccmbsgzx1ka5lz0ygcxlny13xcg5iq54-shell_cmds-319.0.1
```

Looks like `darwin.file_cmds` depends on `less`, and causes massive rebuild, @reckenrode anything we can do to avoid this?

`haskellPackages.ghc` -> `xattr` --(on darwin)-> `darwin.file_cmds.xattr` -> `darwin.file_cmds` -> `less`
