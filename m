From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: fix unicode support
Date: Tue, 18 Mar 2025 21:15:37 +0000
Message-ID: <390887.r2696311893@nixpkgs.nixlore.dev>
In-Reply-To: <390887@nixpkgs.nixlore.dev>
References: <390887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390887#pullrequestreview-2696311893
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, it does not compile:

```
$ nix build --no-link -f. -L ncurses5
...
ncurses-abi5-compat> gzipping man pages under /nix/store/40xhj2msdg8zz6r8rz7inmg5hpwx1r03-ncurses-abi5-compat-6.5-man/share/man/
ncurses-abi5-compat> patching script interpreter paths in /nix/store/40xhj2msdg8zz6r8rz7inmg5hpwx1r03-ncurses-abi5-compat-6.5-man
ncurses-abi5-compat> '/nix/store/yfhlsv43fr7b8247lb0rspaqivk97vxf-ncurses-abi5-compat-6.5-dev/include/ncurses' -> '.'
ncurses-abi5-compat> '/nix/store/yfhlsv43fr7b8247lb0rspaqivk97vxf-ncurses-abi5-compat-6.5-dev/bin/ncurses-config' -> 'ncurses5-config'
ncurses-abi5-compat> ln: /nix/store/yfhlsv43fr7b8247lb0rspaqivk97vxf-ncurses-abi5-compat-6.5-dev/include/ncurses/.: cannot overwrite directory
```

**UPDATE**: pre-existing failure. Not related to the change.
