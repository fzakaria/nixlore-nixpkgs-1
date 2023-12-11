From: "drewc" <drewc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gerbil 0.18 cannot produce working executables on macOS
Date: Mon, 11 Dec 2023 18:52:58 +0000
Message-ID: <272967.c1850689991@nixpkgs.nixlore.dev>
In-Reply-To: <272967@nixpkgs.nixlore.dev>
References: <272967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1850689991
X-GitHub-Login: drewc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

MacOS strips LD_LIBRARY_PATH, DYLD_LIBRARY_PATH and the like so just
passing them in the environment is pointless as they are stripped.

The correct thing is "So be cautious with DYLD_LIBRARY_PATH and friends.
Even better is to pass an -rpath to ld along with a -L<library-path> for
building if needed."

AKA magic linker flags. Apple's `ld`is not gnu's `ld` at all and cannot be.

See:
https://github.com/mighty-gerbils/gerbil/tree/master/homebrew#documentation

It actually makes sense security-wise but can be a real PITA. If you cannot
link properly at build time and need to change the link paths you can use:

       install_name_tool - change dynamic shared library install names

That can add/remove/change the rpaths.

Here is a working binary and the lib bindings. No finesse needed, build
script exactly the same as on linux.

drewc-iMac:ecm-user drewc$ otool -L ~/.gerbil/bin/login
/Users/drewc/.gerbil/bin/login:
        /usr/local/opt/gerbil-scheme/v0.18-47-g0917172a/lib/libgerbil.so
(compatibility version 0.0.0, current version 0.0.0)
        /usr/local/opt/gerbil-scheme/v0.18-47-g0917172a/lib/libgambit.dylib
(compatibility version 0.0.0, current version 0.0.0)
        /usr/local/opt/zlib/lib/libz.1.dylib (compatibility version 1.0.0,
current version 1.3.0)
        ***@***.***/lib/libssl.3.dylib (compatibility version
3.0.0, current version 3.0.0)
        ***@***.***/lib/libcrypto.3.dylib (compatibility
version 3.0.0, current version 3.0.0)
        /usr/local/opt/sqlite/lib/libsqlite3.0.dylib (compatibility version
9.0.0, current version 9.6.0)
        /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current
version 1319.100.3)

HTH,

--drewc

On Mon, Dec 11, 2023 at 9:02 AM François-René Rideau <
***@***.***> wrote:

> Maybe LD_LIBRARY_PATH or some hack can help as a workaround, but we quite
> possibly need some magic linker flags to set the library path right when
> building gsc and the bach binary on mac. I don't have access to a mac at
> this point. Can you help? Maybe @drewc <https://github.com/drewc> can.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/272967#issuecomment-1850491905>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADVTXI5IUXFB5NTCQXSTBDYI44DVAVCNFSM6AAAAABANANTB6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTQNJQGQ4TCOJQGU>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
