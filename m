From: "maddiemort" <maddiemort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Thu, 19 Oct 2023 10:55:19 +0000
Message-ID: <261820.c1770566411@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1770566411
X-GitHub-Login: maddiemort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I inserted this at the beginning of the addition to `postPatch`:

```
      ls -al
      find . -name 'gyp-mac-tool'
      echo "done finding"
```

The output was:

```
total 664
drwxr-xr-x  40 _nixbld1 nixbld   1280 Oct 19 10:54 .
drwx------   5 _nixbld1 nixbld    160 Oct 19 10:54 ..
-rw-r--r--   1 _nixbld1 nixbld   3187 Sep 18 05:18 .clang-format
-rw-r--r--   1 _nixbld1 nixbld    142 Sep 18 05:18 .cpplint
drwxr-xr-x   4 _nixbld1 nixbld    128 Sep 18 05:18 .devcontainer
-rw-r--r--   1 _nixbld1 nixbld    332 Sep 18 05:18 .nycrc
-rw-r--r--   1 _nixbld1 nixbld    707 Sep 18 05:18 .yamllint.yaml
-rw-r--r--   1 _nixbld1 nixbld    268 Sep 18 05:18 BSDmakefile
-rw-r--r--   1 _nixbld1 nixbld  33591 Sep 18 05:18 BUILDING.md
-rw-r--r--   1 _nixbld1 nixbld  51676 Sep 18 05:18 CHANGELOG.md
-rw-r--r--   1 _nixbld1 nixbld    203 Sep 18 05:18 CODE_OF_CONDUCT.md
-rw-r--r--   1 _nixbld1 nixbld   2565 Sep 18 05:18 CONTRIBUTING.md
-rw-r--r--   1 _nixbld1 nixbld   7614 Sep 18 05:18 GOVERNANCE.md
-rw-r--r--   1 _nixbld1 nixbld 115561 Sep 18 05:18 LICENSE
-rw-r--r--   1 _nixbld1 nixbld  53771 Sep 18 05:18 Makefile
-rw-r--r--   1 _nixbld1 nixbld  37320 Sep 18 05:18 README.md
-rw-r--r--   1 _nixbld1 nixbld   9691 Sep 18 05:18 SECURITY.md
-rwxr-xr-x   1 _nixbld1 nixbld   1441 Sep 18 05:18 android-configure
drwxr-xr-x   3 _nixbld1 nixbld     96 Sep 18 05:18 android-patches
-rw-r--r--   1 _nixbld1 nixbld   2794 Sep 18 05:18 android_configure.py
drwxr-xr-x  56 _nixbld1 nixbld   1792 Sep 18 05:18 benchmark
-rw-r--r--   1 _nixbld1 nixbld    475 Sep 18 05:18 codecov.yml
-rw-r--r--   1 _nixbld1 nixbld  22389 Sep 18 05:18 common.gypi
-rwxr-xr-x   1 _nixbld1 nixbld   1425 Sep 18 05:18 configure
-rwxr-xr-x   1 _nixbld1 nixbld  77424 Oct 19 10:54 configure.py
-rwxr-xr-x   1 _nixbld1 nixbld  77471 Sep 18 05:18 configure.py.orig
drwxr-xr-x  25 _nixbld1 nixbld    800 Sep 18 05:18 deps
drwxr-xr-x  14 _nixbld1 nixbld    448 Sep 18 05:18 doc
-rw-r--r--   1 _nixbld1 nixbld   1360 Sep 18 05:18 glossary.md
drwxr-xr-x  69 _nixbld1 nixbld   2208 Sep 18 05:18 lib
-rw-r--r--   1 _nixbld1 nixbld  48445 Sep 18 05:18 node.gyp
-rw-r--r--   1 _nixbld1 nixbld  11844 Sep 18 05:18 node.gypi
-rw-r--r--   1 _nixbld1 nixbld  13597 Sep 18 05:18 onboarding.md
-rw-r--r--   1 _nixbld1 nixbld   1067 Sep 18 05:18 pyproject.toml
drwxr-xr-x 242 _nixbld1 nixbld   7744 Sep 18 05:18 src
drwxr-xr-x  32 _nixbld1 nixbld   1024 Sep 18 05:18 test
drwxr-xr-x  63 _nixbld1 nixbld   2016 Sep 18 05:18 tools
-rw-r--r--   1 _nixbld1 nixbld   3832 Sep 18 05:18 tsconfig.json
drwxr-xr-x   5 _nixbld1 nixbld    160 Sep 18 05:18 typings
-rw-r--r--   1 _nixbld1 nixbld  34407 Sep 18 05:18 vcbuild.bat
done finding
```
