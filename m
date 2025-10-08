From: "lesliek-dev" <lesliek-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connect Monero wallet with Trezor safe 3
Date: Wed, 08 Oct 2025 23:38:34 +0000
Message-ID: <313470.c3383567533@nixpkgs.nixlore.dev>
In-Reply-To: <313470@nixpkgs.nixlore.dev>
References: <313470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313470#issuecomment-3383567533
X-GitHub-Login: lesliek-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue should be reopened, experiencing slightly different error but following the same flow with the Trezor Safe 5. Trezorctl and Trezor Suite work perfectly fine with the device, it is solely both Monero CLI and GUI that are having issues. I am on version 25.05 using the same configuration as above on the latest packages (I'm using the trezor-suite from the unstable branch).

Device behaviour: The application initially recognizes the device as starting it from a new session will prompt the pin to be entered on the Trezor itself, its once the wallet attempts to be opened is when it fails to access the device.

Logs below (ignore invalid password, I fat thumbed that):
```
2025-10-08 23:15:53.459	    7f2a55321e80	INFO	logging	contrib/epee/src/mlog.cpp:274	New log categories: *:WARNING,net:FATAL,net.http:FATAL,net.ssl:FATAL,net.p2p:FATAL,net.cn:FATAL,daemon.rpc:FATAL,global:INFO,verify:FATAL,serialization:FATAL,daemon.rpc.payment:ERROR,stacktrace:INFO,logging:INFO,msgwriter:INFO
2025-10-08 23:15:53.459	    7f2a55321e80	WARNING	frontend	src/wallet/api/wallet.cpp:445	Logging to "/home/lesliek/.cache/monero-project/monero-core/monero-wallet-gui.log"
2025-10-08 23:16:11.696	    7f2a55321e80	WARNING	frontend	src/wallet/api/wallet.cpp:445	qrc:/wizard/WizardWalletInput.qml:111: TypeError: Cannot read property 'btnPrev' of undefined
2025-10-08 23:16:11.697	    7f2a55321e80	WARNING	frontend	src/wallet/api/wallet.cpp:445	qrc:/wizard/WizardWalletInput.qml:112: TypeError: Cannot read property 'btnPrev' of undefined
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: boost::wrapexcept<boost::system::system_error>
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1326ee) [0x55ff04b0e6ee] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x2664b7) [0x55ff04c424b7] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x266531) [0x55ff04c42531] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x31d779) [0x55ff04cf9779] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2e687f) [0x55ff04cc287f] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x26e71e) [0x55ff04c4a71e] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2701ce) [0x55ff04c4c1ce] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x270ac7) [0x55ff04c4cac7] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x29b34c) [0x55ff04c7734c] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x6c023e) [0x55ff0509c23e] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] monero-wallet-gui(+0x6c1c10) [0x55ff0509dc10] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] monero-wallet-gui(+0x6b195c) [0x55ff0508d95c] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] monero-wallet-gui(+0x6b25eb) [0x55ff0508e5eb] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] monero-wallet-gui(+0x42b4d5) [0x55ff04e074d5] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [16] monero-wallet-gui(+0x430c4f) [0x55ff04e0cc4f] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [17] monero-wallet-gui(+0x3c0081) [0x55ff04d9c081] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [18] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [19] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [20] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [21] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [22] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [23] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [24] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: boost::wrapexcept<boost::system::system_error>
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1326ee) [0x55ff04b0e6ee] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x2664b7) [0x55ff04c424b7] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x266531) [0x55ff04c42531] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x31d779) [0x55ff04cf9779] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2e687f) [0x55ff04cc287f] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x26e71e) [0x55ff04c4a71e] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2701ce) [0x55ff04c4c1ce] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x270ac7) [0x55ff04c4cac7] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x29b34c) [0x55ff04c7734c] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x6c023e) [0x55ff0509c23e] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] monero-wallet-gui(+0x6c1c10) [0x55ff0509dc10] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] monero-wallet-gui(+0x6b195c) [0x55ff0508d95c] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] monero-wallet-gui(+0x6b274b) [0x55ff0508e74b] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] monero-wallet-gui(+0x42b3b4) [0x55ff04e073b4] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [16] monero-wallet-gui(+0x430c69) [0x55ff04e0cc69] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [17] monero-wallet-gui(+0x3c0081) [0x55ff04d9c081] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [18] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [19] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [20] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [21] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [22] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [23] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [24] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:25.912	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:16:25.927	    7f2a4e7fc6c0	ERROR	device.trezor	src/device_trezor/device_trezor_base.cpp:140	No matching Trezor device found. Device specifier: ""
2025-10-08 23:16:25.927	    7f2a4e7fc6c0	ERROR	account	src/cryptonote_basic/account.cpp:229	Device connect failed
2025-10-08 23:16:25.927	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: std::runtime_error
2025-10-08 23:16:25.927	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1f6200) [0x55ff04bd2200] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x4d9329) [0x55ff04eb5329] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x38c4d1) [0x55ff04d684d1] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x3c0044) [0x55ff04d9c044] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:25.928	    7f2a4e7fc6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: boost::wrapexcept<boost::system::system_error>
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1326ee) [0x55ff04b0e6ee] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x2664b7) [0x55ff04c424b7] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x266531) [0x55ff04c42531] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x31d779) [0x55ff04cf9779] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2e687f) [0x55ff04cc287f] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x26e71e) [0x55ff04c4a71e] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2701ce) [0x55ff04c4c1ce] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x270ac7) [0x55ff04c4cac7] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x29b34c) [0x55ff04c7734c] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x6c023e) [0x55ff0509c23e] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] monero-wallet-gui(+0x6c1c10) [0x55ff0509dc10] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] monero-wallet-gui(+0x6b195c) [0x55ff0508d95c] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] monero-wallet-gui(+0x6b25eb) [0x55ff0508e5eb] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] monero-wallet-gui(+0x42b4d5) [0x55ff04e074d5] 
2025-10-08 23:16:26.030	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [16] monero-wallet-gui(+0x430c4f) [0x55ff04e0cc4f] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [17] monero-wallet-gui(+0x3c0081) [0x55ff04d9c081] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [18] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [19] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [20] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [21] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [22] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [23] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [24] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: boost::wrapexcept<boost::system::system_error>
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1326ee) [0x55ff04b0e6ee] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x2664b7) [0x55ff04c424b7] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x266531) [0x55ff04c42531] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x31d779) [0x55ff04cf9779] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2e687f) [0x55ff04cc287f] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x26e71e) [0x55ff04c4a71e] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2701ce) [0x55ff04c4c1ce] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x270ac7) [0x55ff04c4cac7] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x29b34c) [0x55ff04c7734c] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x6c023e) [0x55ff0509c23e] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] monero-wallet-gui(+0x6c1c10) [0x55ff0509dc10] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] monero-wallet-gui(+0x6b195c) [0x55ff0508d95c] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] monero-wallet-gui(+0x6b274b) [0x55ff0508e74b] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] monero-wallet-gui(+0x42b3b4) [0x55ff04e073b4] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [16] monero-wallet-gui(+0x430c69) [0x55ff04e0cc69] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [17] monero-wallet-gui(+0x3c0081) [0x55ff04d9c081] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [18] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [19] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [20] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [21] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [22] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [23] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [24] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:26.031	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:16:26.123	    7f2a4effd6c0	ERROR	device.trezor	src/device_trezor/device_trezor_base.cpp:140	No matching Trezor device found. Device specifier: ""
2025-10-08 23:16:26.123	    7f2a4effd6c0	ERROR	account	src/cryptonote_basic/account.cpp:229	Device connect failed
2025-10-08 23:16:26.123	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: std::runtime_error
2025-10-08 23:16:26.123	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1f6200) [0x55ff04bd2200] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x4d9329) [0x55ff04eb5329] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x38c4d1) [0x55ff04d684d1] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x3c0044) [0x55ff04d9c044] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:26.124	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: boost::wrapexcept<boost::system::system_error>
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1326ee) [0x55ff04b0e6ee] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x2664b7) [0x55ff04c424b7] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x266531) [0x55ff04c42531] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x31d779) [0x55ff04cf9779] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2e687f) [0x55ff04cc287f] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x26e71e) [0x55ff04c4a71e] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2701ce) [0x55ff04c4c1ce] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x270ac7) [0x55ff04c4cac7] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x29b34c) [0x55ff04c7734c] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x6c023e) [0x55ff0509c23e] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] monero-wallet-gui(+0x6c1c10) [0x55ff0509dc10] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] monero-wallet-gui(+0x6b195c) [0x55ff0508d95c] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] monero-wallet-gui(+0x6b25eb) [0x55ff0508e5eb] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] monero-wallet-gui(+0x42b4d5) [0x55ff04e074d5] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [16] monero-wallet-gui(+0x430c4f) [0x55ff04e0cc4f] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [17] monero-wallet-gui(+0x3c0081) [0x55ff04d9c081] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [18] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [19] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [20] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [21] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [22] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [23] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [24] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: boost::wrapexcept<boost::system::system_error>
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1326ee) [0x55ff04b0e6ee] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x2664b7) [0x55ff04c424b7] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x266531) [0x55ff04c42531] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x31d779) [0x55ff04cf9779] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x2e687f) [0x55ff04cc287f] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x26e71e) [0x55ff04c4a71e] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2701ce) [0x55ff04c4c1ce] 
2025-10-08 23:16:44.652	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x270ac7) [0x55ff04c4cac7] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x29b34c) [0x55ff04c7734c] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x6c023e) [0x55ff0509c23e] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] monero-wallet-gui(+0x6c1c10) [0x55ff0509dc10] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] monero-wallet-gui(+0x6b195c) [0x55ff0508d95c] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] monero-wallet-gui(+0x6b274b) [0x55ff0508e74b] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] monero-wallet-gui(+0x42b3b4) [0x55ff04e073b4] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [16] monero-wallet-gui(+0x430c69) [0x55ff04e0cc69] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [17] monero-wallet-gui(+0x3c0081) [0x55ff04d9c081] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [18] monero-wallet-gui(+0x2c2d6a) [0x55ff04c9ed6a] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [19] monero-wallet-gui(+0x2c339c) [0x55ff04c9f39c] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [20] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [21] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [22] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [23] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [24] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:16:44.653	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:19:37.625	    7f2a55321e80	INFO	logging	contrib/epee/src/mlog.cpp:274	New log categories: *:WARNING,net:FATAL,net.http:FATAL,net.ssl:FATAL,net.p2p:FATAL,net.cn:FATAL,daemon.rpc:FATAL,global:INFO,verify:FATAL,serialization:FATAL,daemon.rpc.payment:ERROR,stacktrace:INFO,logging:INFO,msgwriter:INFO
2025-10-08 23:19:37.662	    7f2a4effd6c0	ERROR	wallet.wallet2	src/wallet/wallet2.cpp:5297	!r. THROW EXCEPTION: error::invalid_password
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: tools::error::invalid_password
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x596cef) [0x55ff04f72cef] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x4a3eed) [0x55ff04e7feed] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x4d2a96) [0x55ff04eaea96] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x4f60f0) [0x55ff04ed20f0] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x38a3e8) [0x55ff04d663e8] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x3bff1b) [0x55ff04d9bf1b] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2c0f70) [0x55ff04c9cf70] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x2c1493) [0x55ff04c9d493] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:19:37.662	    7f2a4effd6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:19:37.662	    7f2a4effd6c0	ERROR	WalletAPI	src/wallet/api/wallet.cpp:752	Error opening wallet: invalid password
2025-10-08 23:19:37.664	    7f2a55321e80	ERROR	frontend	src/wallet/api/wallet.cpp:449	Error opening wallet with password:  invalid password
2025-10-08 23:19:54.537	    7f2a55321e80	INFO	logging	contrib/epee/src/mlog.cpp:274	New log categories: *:WARNING,net:FATAL,net.http:FATAL,net.ssl:FATAL,net.p2p:FATAL,net.cn:FATAL,daemon.rpc:FATAL,global:INFO,verify:FATAL,serialization:FATAL,daemon.rpc.payment:ERROR,stacktrace:INFO,logging:INFO,msgwriter:INFO
2025-10-08 23:19:54.601	    7f2a4f7fe6c0	WARNING	wallet.wallet2	src/wallet/wallet2.cpp:5299	Account on device. Initing device...
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: hw::trezor::exc::CommunicationException
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1c1f76) [0x55ff04b9df76] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x7b1ef2) [0x55ff0518def2] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x7b1da5) [0x55ff0518dda5] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x7b1c45) [0x55ff0518dc45] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x73aabe) [0x55ff05116abe] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x4a422a) [0x55ff04e8022a] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x4d2a96) [0x55ff04eaea96] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x4f60f0) [0x55ff04ed20f0] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x38a3e8) [0x55ff04d663e8] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x3bff1b) [0x55ff04d9bf1b] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] monero-wallet-gui(+0x2c0f70) [0x55ff04c9cf70] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] monero-wallet-gui(+0x2c1493) [0x55ff04c9d493] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [16] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [17] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [18] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:19:54.690	    7f2a4f7fe6c0	ERROR	device.trezor	src/device_trezor/device_trezor_base.cpp:171	Disconnect exception: Failed to release device
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: hw::trezor::exc::CommunicationException
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x1c1cc6) [0x55ff04b9dcc6] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x7b41ce) [0x55ff051901ce] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x4a4243) [0x55ff04e80243] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x4d2a96) [0x55ff04eaea96] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x4f60f0) [0x55ff04ed20f0] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x38a3e8) [0x55ff04d663e8] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x3bff1b) [0x55ff04d9bf1b] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x2c0f70) [0x55ff04c9cf70] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x2c1493) [0x55ff04c9d493] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [15] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	ERROR	device.trezor	src/device_trezor/device_trezor_base.cpp:152	Open exception: Failed to acquire device
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	ERROR	wallet.wallet2	src/wallet/wallet2.cpp:5306	!hwdev.connect(). THROW EXCEPTION: error::wallet_internal_error
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:134	Exception: tools::error::wallet_internal_error
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:135	Unwound call stack:
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [1]  0xae) [0x55ff04b26ec3]:__cxa_throw+0xae) [0x55ff04b26ec3]
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [2] monero-wallet-gui(+0x589d63) [0x55ff04f65d63] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [3] monero-wallet-gui(+0x4a43ba) [0x55ff04e803ba] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [4] monero-wallet-gui(+0x4d2a96) [0x55ff04eaea96] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [5] monero-wallet-gui(+0x4f60f0) [0x55ff04ed20f0] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [6] monero-wallet-gui(+0x38a3e8) [0x55ff04d663e8] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [7] monero-wallet-gui(+0x3bff1b) [0x55ff04d9bf1b] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [8] monero-wallet-gui(+0x2c0f70) [0x55ff04c9cf70] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [9] monero-wallet-gui(+0x2c1493) [0x55ff04c9d493] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [10] monero-wallet-gui(+0x2eee93) [0x55ff04ccae93] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [11] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xeabf1) [0x7f2a5b8eabf1] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [12] /nix/store/x39ids55l0q41haifyqgjkcalnah21b3-qtbase-5.15.16/lib/libQt5Core.so.5(+0xe71fa) [0x7f2a5b8e71fa] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [13] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x97e63) [0x7f2a5a097e63] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	    [14] /nix/store/cg9s562sa33k78m63njfn1rw47dp9z0i-glibc-2.40-66/lib/libc.so.6(+0x11bdbc) [0x7f2a5a11bdbc] 
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	INFO	stacktrace	src/common/stack_trace.cpp:173	
2025-10-08 23:19:54.702	    7f2a4f7fe6c0	ERROR	WalletAPI	src/wallet/api/wallet.cpp:752	Error opening wallet: Could not connect to the device Trezor
2025-10-08 23:19:54.704	    7f2a55321e80	ERROR	frontend	src/wallet/api/wallet.cpp:449	Error opening wallet with password:  Could not connect to the device Trezor

```
