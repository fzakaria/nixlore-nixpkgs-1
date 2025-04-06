From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kikit: 1.7.1 -> 1.7.2, python3.pkgs.pcbnewtransition: 0.5.0 -> 0.5.2: Fix kikit build
Date: Sun, 06 Apr 2025 18:02:54 +0000
Message-ID: <395213.c2781536430@nixpkgs.nixlore.dev>
In-Reply-To: <395213@nixpkgs.nixlore.dev>
References: <395213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395213#issuecomment-2781536430
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thought, @vcunat! Here's the diff:

diff.nix
```nix
{
  pkgs ? import <nixpkgs> { },
}:

let
  version = "1.7.2";
  src1 = pkgs.fetchFromGitHub {
    owner = "yaqwsx";
    repo = "KiKit";
    tag = "v${version}";
    hash = "sha256-dM4koOoWuwo8vjq6AM+U3PpYFEcg9Xbk1xhAnTiKRpA=";
  };
  src2 = pkgs.fetchFromGitHub {
    owner = "yaqwsx";
    repo = "KiKit";
    tag = "v${version}";
    hash = "sha256-mwe/CajmQD5nDNYtQXRQm4vIJJiY7P5uFrvn8Ngjqc4=";
  };
in

pkgs.runCommandNoCC "kikit-diff"
  {
    buildInputs = [ pkgs.difftastic ];
  }
  ''
    difft --skip-unchanged --color=always --display=inline ${src1} ${src2} > $out
  ''
```
```
$ cat $(nix-build diff.nix)
this derivation will be built:
  /nix/store/qhmf09hlavssjr9vq73rfi0s68g56s54-kikit-diff.drv
building '/nix/store/qhmf09hlavssjr9vq73rfi0s68g56s54-kikit-diff.drv'...
diff -ru /nix/store/lrm67fnkrp3zm7kbzn8xgbf4vkl077ld-source/kikit/_version.py /nix/store/m38r7x0ka8mcng1ig5rdy2b1x19vc78f-source/kikit/_version.py
--- /nix/store/lrm67fnkrp3zm7kbzn8xgbf4vkl077ld-source/kikit/_version.py        1970-01-01 00:00:01.000000000 +0000
+++ /nix/store/m38r7x0ka8mcng1ig5rdy2b1x19vc78f-source/kikit/_version.py        1970-01-01 00:00:01.000000000 +0000
@@ -26,7 +26,7 @@
     # setup.py/versioneer.py will grep for the variable names, so they must
     # each be defined on a line of their own. _version.py will just call
     # get_keywords().
-    git_refnames = " (HEAD -> master, tag: v1.7.2)"
+    git_refnames = " (tag: v1.7.2)"
     git_full = "410ea3c6b346695fed893dc1c5082cd3756faf26"
     git_date = "2025-04-01 08:31:21 +0200"
     keywords = {"refnames": git_refnames, "full": git_full, "date": git_date}
```
It looks like [kikit uses `export-subst`](https://github.com/yaqwsx/KiKit/blob/v1.7.2/.gitattributes), which causes [`fetchFromGitHub` to behave non-deterministically](https://github.com/NixOS/nixpkgs/issues/84312). Yikes.

I've added another commit to this PR which hacks around the non-determinism.
