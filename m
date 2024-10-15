From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd wrapper script breaks clangd for ARM by adding unwanted x86_64 include paths
Date: Tue, 15 Oct 2024 22:22:12 +0000
Message-ID: <348791.c2415272349@nixpkgs.nixlore.dev>
In-Reply-To: <348791@nixpkgs.nixlore.dev>
References: <348791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348791#issuecomment-2415272349
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out the clangd wrapper script:
```
$ cat /nix/store/0vwmhvjdkli5jz8aygdb6psn9nar660h-clang-tools-18.1.8/bin/clangd
#!/nix/store/1xhds5s320nfp2022yjah1h7dpv8qqns-bash-5.2p32/bin/sh

buildcpath() {
  local path after
  while (( $# )); do
    case $1 in
        -isystem)
            shift
            path=$path${path:+':'}$1
            ;;
        -idirafter)
            shift
            after=$after${after:+':'}$1
            ;;
    esac
    shift
  done
  echo $path${after:+':'}$after
}

export CPATH=${CPATH}${CPATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
                                               $(</nix/store/qg9s4a1473skkrsrh1nykfvxm6w5p23d-clang-wrapper-18.1.8/nix-support/libc-cflags)):/nix/store/qg9s4a1473skkrsrh1nykfvxm6w5p23d-clang-wrapper-18.1.8/resource-root/include
export CPLUS_INCLUDE_PATH=${CPLUS_INCLUDE_PATH}${CPLUS_INCLUDE_PATH:+':'}$(buildcpath ${NIX_CFLAGS_COMPILE} \
                                                                                      $(</nix/store/qg9s4a1473skkrsrh1nykfvxm6w5p23d-clang-wrapper-18.1.8/nix-support/libcxx-cxxflags) \
                                                                                      $(</nix/store/qg9s4a1473skkrsrh1nykfvxm6w5p23d-clang-wrapper-18.1.8/nix-support/libc-cflags)):/nix/store/qg9s4a1473skkrsrh1nykfvxm6w5p23d-clang-wrapper-18.1.8/resource-root/include

exec -a "$0" /nix/store/maa8li4ybxv6hb2k23n4akqdk609fh1r-clang-18.1.8/bin/$(basename $0) "$@"
```
Adds include paths to `clangd` via environmental variables (`CPATH` and `CPLUS_INCLUDE_PATH`). These include paths are unwanted for ARM compilation and break `clangd`, with wrong include paths the language server doesn't work properly.
