From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: darwin.Libsystem
Date: Thu, 21 Mar 2024 16:05:50 +0000
Message-ID: <288746.c2012801103@nixpkgs.nixlore.dev>
In-Reply-To: <288746@nixpkgs.nixlore.dev>
References: <288746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288746#issuecomment-2012801103
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love some clues on debugging this. The following commands fail unexpectedly for me:

```
$ nix develop --unpack '/nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv^*'
variable $src or $srcs should point to the source

$ nix develop '/nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv^*'
Runes-MacBook-Pro:~ rune$ unpackPhase
variable $src or $srcs should point to the source
exit
```

I'm trying to enter a shell where I can run the failing unpack phase manually.

**EDIT:** I managed to reproduce like this:

```
➜  ~ nix derivation show '/nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv^*'
{
  "/nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv": {
    "args": [
      "-e",
      "/nix/store/g0gn91m56b267ncx05w93kihyqia39cm-builder.sh"
    ],
    "builder": "/nix/store/rsl77yd5mm22gvlrdqhqdva8n4axb1p8-bootstrap-tools/bin/bash",
    "env": {
      "SSL_CERT_FILE": "/no-cert-file.crt",
      "__darwinAllowLocalNetworking": "",
      "__impureHostDeps": "/bin/sh /usr/lib/libSystem.B.dylib /usr/lib/system/libunc.dylib /dev/zero /dev/random /dev/urandom /bin/sh",
      "__propagatedImpureHostDeps": "",
      "__propagatedSandboxProfile": "",
      "__sandboxProfile": "",
      "__structuredAttrs": "",
      "buildInputs": "",
      "builder": "/nix/store/rsl77yd5mm22gvlrdqhqdva8n4axb1p8-bootstrap-tools/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "curlOpts": "",
      "curlOptsList": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "downloadToTemp": "1",
      "executable": "",
      "impureEnvVars": "http_proxy https_proxy ftp_proxy all_proxy no_proxy NIX_CURL_FLAGS NIX_HASHED_MIRRORS NIX_CONNECT_TIMEOUT NIX_MIRRORS_alsa NIX_MIRRORS_apache NIX_MIRRORS_bioc NIX_MIRRORS_bitlbee NIX_MIRRORS_centos NIX_MIRRORS_cpan NIX_MIRRORS_cran NIX_MIRRORS_debian NIX_MIRRORS_fedora NIX_MIRRORS_gcc NIX_MIRRORS_gentoo NIX_MIRRORS_gnome NIX_MIRRORS_gnu NIX_MIRRORS_gnupg NIX_MIRRORS_hackage NIX_MIRRORS_hashedMirrors NIX_MIRRORS_ibiblioPubLinux NIX_MIRRORS_imagemagick NIX_MIRRORS_kde NIX_MIRRORS_kernel NIX_MIRRORS_luarocks NIX_MIRRORS_maven NIX_MIRRORS_mozilla NIX_MIRRORS_mysql NIX_MIRRORS_openbsd NIX_MIRRORS_opensuse NIX_MIRRORS_osdn NIX_MIRRORS_postgresql NIX_MIRRORS_pypi NIX_MIRRORS_qt NIX_MIRRORS_sageupstream NIX_MIRRORS_samba NIX_MIRRORS_savannah NIX_MIRRORS_sourceforge NIX_MIRRORS_steamrt NIX_MIRRORS_tcsh NIX_MIRRORS_testpypi NIX_MIRRORS_ubuntu NIX_MIRRORS_xfce NIX_MIRRORS_xorg",
      "mesonFlags": "",
      "mirrorsFile": "/nix/store/7vyj97qbizk5rw5l3v14y69dvq7xn6cr-mirrors-list",
      "name": "source",
      "nativeBuildInputs": "/nix/store/rsl77yd5mm22gvlrdqhqdva8n4axb1p8-bootstrap-tools /nix/store/n19s9m0zn561a1dz174v9glrjw8afkkq-unzip-6.0 ",
      "nixpkgsVersion": "24.05",
      "out": "/nix/store/a18g6gvfs8xbw33a9hq9nh3g3sl8r83p-source",
      "outputHash": "11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf",
      "outputHashAlgo": "sha256",
      "outputHashMode": "recursive",
      "outputs": "out",
      "patches": "",
      "postFetch": "unpackDir=\"$TMPDIR/unpack\"\nmkdir \"$unpackDir\"\ncd \"$unpackDir\"\n\nrenamed=\"$TMPDIR/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz\"\nmv \"$downloadedFile\" \"$renamed\"\nunpackFile \"$renamed\"\nchmod -R +w \"$unpackDir\"\nif [ $(ls -A \"$unpackDir\" | wc -l) != 1 ]; then\n  echo \"error: zip file must contain a single file or directory.\"\n  echo \"hint: Pass stripRoot=false; to fetchzip to assume flat list of files.\"\n  exit 1\nfi\nfn=$(cd \"$unpackDir\" && ls -A)\nif [ -f \"$unpackDir/$fn\" ]; then\n  mkdir $out\nfi\nmv \"$unpackDir/$fn\" \"$out\"\n# The archive contains both `src/opendirectory` and `src/OpenDirectory`,\n# pre-create the directory to choose the canonical case on\n# case-insensitive filesystems.\nmkdir -p $out/src/OpenDirectory\n\ncd $out\ntar -xzf $downloadedFile --strip-components=1\nrm -r $out/src/libm\n\n# If `src/opendirectory` and `src/OpenDirectory` refer to different\n# things, then combine them into `src/OpenDirectory` to match the result\n# on case-insensitive filesystems.\nif [ \"$(stat -c %i src/opendirectory)\" != \"$(stat -c %i src/OpenDirectory)\" ]; then\n  mv src/opendirectory/* src/OpenDirectory/\n  rmdir src/opendirectory\nfi\n\n\nchmod 755 \"$out\"\n",
      "preferHashedMirrors": "1",
      "preferLocalBuild": "1",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "showURLs": "",
      "stdenv": "/nix/store/dgifhvg590wh9z143x0j2cp87r23lnj1-bootstrap-stage0-stdenv-darwin",
      "strictDeps": "",
      "system": "x86_64-darwin",
      "urls": "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz"
    },
    "inputDrvs": {
      "/nix/store/djrbsrhn5y724x18pf8gmvqzn46v6ca2-mirrors-list.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/qrnrd67a52abij4hdrv96zxkp29p4c1s-bootstrap-stage0-stdenv-darwin.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/r27kaz5y7i9mayppbchh509dqxffbbyz-unzip-6.0.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/wn8fif83s2lwxl8n4s7916c3pj8lli6l-bootstrap-tools.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/g0gn91m56b267ncx05w93kihyqia39cm-builder.sh"
    ],
    "name": "source",
    "outputs": {
      "out": {
        "hash": "2ecfff2dd5d1616bd69dd2e070217dc3411ff12cfdad61600185da43b80b6585",
        "hashAlgo": "r:sha256",
        "path": "/nix/store/a18g6gvfs8xbw33a9hq9nh3g3sl8r83p-source"
      }
    },
    "system": "x86_64-darwin"
  }
}
➜  ~ nix develop '/nix/store/716ip9bqnx9zh9alzrk3sw8bx8fjfyv7-source.drv^*'
Runes-MacBook-Pro:~ rune$ cd $(mktemp -d)
Runes-MacBook-Pro:tmp.G1uqtxJW7a rune$ /nix/store/rsl77yd5mm22gvlrdqhqdva8n4axb1p8-bootstrap-tools/bin/bash -e /nix/store/g0gn91m56b267ncx05w93kihyqia39cm-builder.sh

trying https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 12.5M    0 12.5M    0     0  3941k      0 --:--:--  0:00:03 --:--:-- 4606k
unpacking source archive /tmp/nix-shell.S3O3Ve/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
tar (child): /tmp/nix-shell.S3O3Ve/file: Cannot open: No such file or directory
tar (child): Error is not recoverable: exiting now
tar: Child returned status 2
tar: Error is not recoverable: exiting now
Runes-MacBook-Pro:tmp.G1uqtxJW7a rune$ ls -lR /tmp/nix-shell.S3O3Ve
/tmp/nix-shell.S3O3Ve:
total 13584
-rw-r--r-- 1 rune wheel 13189514 Mar 21 17:17 d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
-rw-r--r-- 1 rune wheel     7084 Mar 21 17:17 env-vars
drwx------ 5 rune wheel      160 Mar 21 17:17 tmp.G1uqtxJW7a
drwxr-xr-x 2 rune wheel       64 Mar 21 17:17 unpack

/tmp/nix-shell.S3O3Ve/tmp.G1uqtxJW7a:
total 12
-rw-r--r-- 1 rune wheel   3 Mar 21 17:17 code
-rw-r--r-- 1 rune wheel 131 Mar 21 17:17 cookies
-rw-r--r-- 1 rune wheel  49 Mar 21 17:17 log

/tmp/nix-shell.S3O3Ve/unpack:
total 0
Runes-MacBook-Pro:tmp.G1uqtxJW7a rune$ ls -lR
.:
total 12
-rw-r--r-- 1 rune wheel   3 Mar 21 17:17 code
-rw-r--r-- 1 rune wheel 131 Mar 21 17:17 cookies
-rw-r--r-- 1 rune wheel  49 Mar 21 17:17 log
```
