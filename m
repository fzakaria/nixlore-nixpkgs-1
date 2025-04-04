From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluespec: Fix wrong executable name for bsc
Date: Fri, 04 Apr 2025 16:05:54 +0000
Message-ID: <396049.rc2029088593@nixpkgs.nixlore.dev>
In-Reply-To: <396049.rc2029048332@nixpkgs.nixlore.dev>
References: <396049@nixpkgs.nixlore.dev> <396049.rc2029048332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396049#discussion_r2029088593
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluespec/package.nix b/pkgs/by-name/bl/bluespec/package.nix
> @@ -212,12 +214,16 @@ stdenv.mkDerivation rec {
> [...]
>    postFixup = ''
>      # https://github.com/B-Lang-org/bsc/blob/65e3a87a17f6b9cf38cbb7b6ad7a4473f025c098/src/comp/bsc.hs#L1839
> -    wrapProgram $out/bin/bsc --prefix PATH : ${
> -      lib.makeBinPath (if stdenv.hostPlatform.isDarwin then [ cctools ] else [ targetPackages.stdenv.cc ])
> -    }
> +    # `/bin/bsc` is a bash script which the script name to call the binary in the `/bin/core` directory
> +    # thus wrapping `/bin/bsc` messes up the scriptname detection in it.
> +    wrapProgram $out/bin/core/bsc \

> In $out/bin there should be no directories in the first place 😓

```
#!/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash

# Find the absolute name and location of this script
#
ABSNAME="$(cd "${0%/*}"; echo $PWD)/${0##*/}"
SCRIPTNAME="${ABSNAME##*/}"
BINDIR="${ABSNAME%/*}"

# Set BLUESPECDIR based on the location
BLUESPECDIR="$(cd ${BINDIR}/../lib; echo $PWD)"
export BLUESPECDIR

# Add the dynamically-linked SAT libraries to the load path
if [ -n "$BLUESPEC_LD_LIBRARY_PATH" ] ; then
    LD_LIBRARY_PATH=${BLUESPEC_LD_LIBRARY_PATH}:${LD_LIBRARY_PATH}
    DYLD_LIBRARY_PATH=${BLUESPEC_LD_LIBRARY_PATH}:${DYLD_LIBRARY_PATH}
fi
LD_LIBRARY_PATH=${LD_LIBRARY_PATH}:${BLUESPECDIR}/SAT
DYLD_LIBRARY_PATH=${DYLD_LIBRARY_PATH}:${BLUESPECDIR}/SAT
export LD_LIBRARY_PATH
export DYLD_LIBRARY_PATH

# Determine the actual executable to run
BLUESPECEXEC=${BINDIR}/core/${SCRIPTNAME}

if [ ! -x "$BLUESPECEXEC" ] ; then
    echo "Error Bluespec executable not found: ${BLUESPECEXEC}"
    exit 1;
fi

exec $BLUESPECEXEC "$@"
```

Upstream is doing their own kind of wrapping, all the scripts in `bin/` are this.
https://github.com/B-Lang-org/bsc/blob/main/src/comp/wrapper.sh

Where do you think would be a good location to put the `core` dir in? It seems that all that needs to be done is move the dir and replace the path in `BLUESPECEXEC=`.
Maybe `$out/lib/bluespec-core-bins`
