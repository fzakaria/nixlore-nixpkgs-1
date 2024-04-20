From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ofborg failling due to missing `cxxabi`
Date: Sat, 20 Apr 2024 19:39:26 +0000
Message-ID: <305610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305610
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The ofborg evaluation fails due to missing `attribute 'cxxabi' missing` in `pkgs/tools/virtualization/ovftool/default.nix:174:53`

This commit seems to be the source of the issue https://github.com/NixOS/nixpkgs/commit/a5c2fa9641a00c9c214c5c044337e76864ed49b4:
in `preFixup`:

```nix
  preFixup = lib.optionalString stdenv.isLinux ''
    addAutoPatchelfSearchPath "$out/lib"
  '' + lib.optionalString stdenv.isDarwin ''
# ...
change_args+=(-change /usr/lib/libc++.1.dylib ${stdenv.cc.libcxx.cxxabi}/lib/libc++.1.dylib)
# ...
'';
```

`libcxxabi` no longer exist and was replaced by `libcxx`

Thanks to @COLAMAroro to help me investigate the issue

Notify maintaner: @thanegill 

Affected evalutations:
#305608 #305535 #276788 #305404 #303370 #305606 #305605 #305604 #305603 #305602 #296682 #305600

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305610
