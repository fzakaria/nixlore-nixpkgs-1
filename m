From: "gebi" <gebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env upgrade replaces sqlite 3.43.2 with sqlite-20190813-git with missing sqlite3 binary
Date: Sat, 30 Dec 2023 15:19:04 +0000
Message-ID: <277571.c1872547088@nixpkgs.nixlore.dev>
In-Reply-To: <277571@nixpkgs.nixlore.dev>
References: <277571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277571#issuecomment-1872547088
X-GitHub-Login: gebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

culprint seems to be from `pkgs/development/lisp-modules/imported.nix` line 64327 that somehow creates an sqlite pkg that overwrites the normally expected sqlite pkg and overrides it on upgrade, removing sqlite3 binary.

ping to maintainers of the suspected pkg added
@7c6f434c @lukego @nagy @Uthar @hraban 

snippet of `manifest.nix` (with full file attached)
```nix
[
  {
    meta = {
      available = true;
      broken = false;
      insecure = false;
      maintainers = [
        { email = "7c6f434c@mail.ru"; github = "7c6f434c"; githubId = 1891350; name = "Michael Raskin"; }
        { email = "luke@snabb.co"; github = "lukego"; githubId = 13791; name = "Luke Gorrie"; }
        { email = "danielnagy@posteo.de"; github = "nagy"; githubId = 692274; keys = [{fingerprint = "F6AE 2C60 9196 A1BC ECD8  7108 1B8E 8DCB 576F B671";}]; name = "Daniel Nagy"; }
        { email = "galkowskikasper@gmail.com"; github = "Uthar"; githubId = 15697697; name = "Kasper Gałkowski"; }
        { email = "hraban@0brg.net"; github = "hraban"; githubId = 137852; name = "Hraban Luyat"; }
      ];
      name = "sqlite-20190813-git";
      outputsToInstall = [ "out" ];
      position =
        "/nix/store/j8sh7dkdp9lrlw6qhyj415zzy8vg2ds2-nixpkgs/nixpkgs/pkgs/development/lisp-modules/imported.nix:64327";
      unfree = false;
      unsupported = false;
    };
    name = "sqlite-20190813-git";
    out = {
      outPath =
        "/nix/store/m797p5r52savpgcz2kah8673mq5bqpg7-sqlite-20190813-git";
    };
    outPath = "/nix/store/m797p5r52savpgcz2kah8673mq5bqpg7-sqlite-20190813-git";
    outputs = [ "out" ];
    system = "x86_64-linux";
    type = "derivation";
  }
  {
    meta = { };
    name = "nix-2.19.2";
    out = {
      outPath = "/nix/store/smfmnz0ylx80wkbqbjibj7zcw4q668xp-nix-2.19.2";
    };
...
```

file system content
```shell
# ls -lah /nix/store/m797p5r52savpgcz2kah8673mq5bqpg7-sqlite-20190813-git/
total 548K
dr-xr-xr-x   3 root root   4,0K  1. Jan 1970  .
drwxrwxr-t 321 root nixbld 316K 30. Dez 14:54 ..
-r--r--r--   1 root root    11K  1. Jan 1970  cache.fasl
-r--r--r--   1 root root   2,6K  1. Jan 1970  cache.lisp
-r--r--r--   1 root root    39K  1. Jan 1970  index.html
dr-xr-xr-x   2 root root   4,0K  1. Jan 1970  nix-support
-r--r--r--   1 root root    834  1. Jan 1970  sqlite.asd
-r--r--r--   1 root root    76K  1. Jan 1970  sqlite.fasl
-r--r--r--   1 root root    38K  1. Jan 1970  sqlite-ffi.fasl
-r--r--r--   1 root root   4,5K  1. Jan 1970  sqlite-ffi.lisp
-r--r--r--   1 root root    24K  1. Jan 1970  sqlite.lisp
-r--r--r--   1 root root   6,0K  1. Jan 1970  sqlite-tests.lisp
-r--r--r--   1 root root    941  1. Jan 1970  style.css
```
