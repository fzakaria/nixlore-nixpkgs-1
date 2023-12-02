From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncurses: postFixup related to unicode support should be conditioned on unicode support
Date: Sat, 02 Dec 2023 17:06:36 +0000
Message-ID: <271716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271716
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ncurses` package lets us build without support for Unicode:

https://github.com/NixOS/nixpkgs/blob/2580b79ca42c46225339ad80d4d29894659e31ed/pkgs/development/libraries/ncurses/default.nix#L35

However, `postFixup` runs unconditionally and attempts to create backwards-compatible links:

https://github.com/NixOS/nixpkgs/blob/2580b79ca42c46225339ad80d4d29894659e31ed/pkgs/development/libraries/ncurses/default.nix#L92-L95

This fails when `unicodeSupport` is `false` (full log: https://gist.github.com/ConnorBaker/980ed70786f7aeef2c24dac578746337):
```console
post-installation fixup
Patching '/nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/lib/pkgconfig/form.pc' includedir to output /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev
Patching '/nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/lib/pkgconfig/menu.pc' includedir to output /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev
Patching '/nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/lib/pkgconfig/ncurses++.pc' includedir to output /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev
Patching '/nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/lib/pkgconfig/ncurses.pc' includedir to output /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev
Patching '/nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/lib/pkgconfig/panel.pc' includedir to output /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4
shrinking /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4/lib/libncurses.so.6.4
shrinking /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4/lib/libform.so.6.4
shrinking /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4/lib/libpanel.so.6.4
shrinking /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4/lib/libmenu.so.6.4
checking for references to /build/ in /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4...
patching script interpreter paths in /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4
stripping (with command strip and flags -S -p) in  /nix/store/xjin9rc76k1nbmh90yc9jdvdjic55r1l-ncurses-6.4/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev
shrinking /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/tic
shrinking /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/tabs
shrinking /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/clear
shrinking /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/infocmp
shrinking /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/tput
shrinking /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/toe
shrinking /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/tset
checking for references to /build/ in /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev...
patching script interpreter paths in /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev
stripping (with command strip and flags -S -p) in  /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/lib /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qqyjglv7wiy563lb0mz27m0dsn203ipn-ncurses-6.4-man
checking for references to /build/ in /nix/store/qqyjglv7wiy563lb0mz27m0dsn203ipn-ncurses-6.4-man...
gzipping man pages under /nix/store/qqyjglv7wiy563lb0mz27m0dsn203ipn-ncurses-6.4-man/share/man/
patching script interpreter paths in /nix/store/qqyjglv7wiy563lb0mz27m0dsn203ipn-ncurses-6.4-man
'/nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/include/ncurses' -> '.'
'/nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/bin/ncurses-config' -> 'ncurses6-config'
ln: /nix/store/2clrkgr5p7p25zk8309wc0nb8ychmzz4-ncurses-6.4-dev/include/ncurses/.: cannot overwrite directory
/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```
This can be fixed using an override to rewrite `postFixup`:
```nix
{
  lib,
  ncurses,
  stdenv,
}:
let
  abiVersion = "6";
  unicodeSupport = false;
in
(ncurses.override {inherit abiVersion unicodeSupport;}).overrideAttrs (
  finalAttrs: prevAttrs: {
    postFixup =
      let
        abiVersion-extension =
          if stdenv.isDarwin then "${abiVersion}.$dylibtype" else "$dylibtype.${abiVersion}";
      in
      ''
        # Determine what suffixes our libraries have
        suffix="$(awk -F': ' 'f{print $3; f=0} /default library suffix/{f=1}' config.log)"
      ''
      # When building a wide-character (Unicode) build, create backward
      # compatibility links from the the "normal" libraries to the
      # wide-character libraries (e.g. libncurses.so to libncursesw.so).
      + lib.optionalString unicodeSupport ''
        libs="$(ls $dev/lib/pkgconfig | tr ' ' '\n' | sed "s,\(.*\)$suffix\.pc,\1,g")"
        suffixes="$(echo "$suffix" | awk '{for (i=1; i < length($0); i++) {x=substr($0, i+1, length($0)-i); print x}}')"

        # Get the path to the config util
        cfg=$(basename $dev/bin/ncurses*-config)

        # symlink the full suffixed include directory
        ln -svf . $dev/include/ncurses$suffix

        for newsuffix in $suffixes ""; do
          # Create a non-abi versioned config util links
          ln -svf $cfg $dev/bin/ncurses$newsuffix-config

          # Allow for end users who #include <ncurses?w/*.h>
          ln -svf . $dev/include/ncurses$newsuffix

          for library in $libs; do
            for dylibtype in so dll dylib; do
              if [ -e "$out/lib/lib''${library}$suffix.$dylibtype" ]; then
                ln -svf lib''${library}$suffix.$dylibtype $out/lib/lib$library$newsuffix.$dylibtype
                ln -svf lib''${library}$suffix.${abiVersion-extension} $out/lib/lib$library$newsuffix.${abiVersion-extension}
                if [ "ncurses" = "$library" ]
                then
                  # make libtinfo symlinks
                  ln -svf lib''${library}$suffix.$dylibtype $out/lib/libtinfo$newsuffix.$dylibtype
                  ln -svf lib''${library}$suffix.${abiVersion-extension} $out/lib/libtinfo$newsuffix.${abiVersion-extension}
                fi
              fi
            done
            for statictype in a dll.a la; do
              if [ -e "$out/lib/lib''${library}$suffix.$statictype" ]; then
                ln -svf lib''${library}$suffix.$statictype $out/lib/lib$library$newsuffix.$statictype
                if [ "ncurses" = "$library" ]
                then
                  # make libtinfo symlinks
                  ln -svf lib''${library}$suffix.$statictype $out/lib/libtinfo$newsuffix.$statictype
                fi
              fi
            done
            ln -svf ''${library}$suffix.pc $dev/lib/pkgconfig/$library$newsuffix.pc
          done
        done
      ''
      # Unconditional patches
      + ''
        # add pkg-config aliases for libraries that are built-in to libncurses(w)
        for library in tinfo tic; do
          for suffix in "" ${lib.optionalString unicodeSupport "w"}; do
            ln -svf ncurses$suffix.pc $dev/lib/pkgconfig/$library$suffix.pc
          done
        done

        # move some utilities to $bin
        # these programs are used at runtime and don't really belong in $dev
        moveToOutput "bin/clear" "$out"
        moveToOutput "bin/reset" "$out"
        moveToOutput "bin/tabs" "$out"
        moveToOutput "bin/tic" "$out"
        moveToOutput "bin/tput" "$out"
        moveToOutput "bin/tset" "$out"
        moveToOutput "bin/captoinfo" "$out"
        moveToOutput "bin/infotocap" "$out"
        moveToOutput "bin/infocmp" "$out"
      '';
  }
)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271716
