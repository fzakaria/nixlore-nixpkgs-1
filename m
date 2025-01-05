From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sun, 05 Jan 2025 16:28:00 +0000
Message-ID: <370992.c2571680406@nixpkgs.nixlore.dev>
In-Reply-To: <370992@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#issuecomment-2571680406
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `-cc $CC` to the `rebuild` command for the post build phase and I got some progress but new problems:
```
lua-language-server> riscv64-unknown-linux-gnu-cc build/obj/source_bootstrap/main.obj build/obj/source_bee/lua-seri.obj build/obj/source_bee/format.obj build/obj/source_bee/error.obj build/obj/source_bee/filewatch_linux.obj build/obj/source_bee/bpoll_linux.obj build/obj/source_bee/endpoint.obj build/obj/source_bee/socket.obj build/obj/source_bee/process_select.obj build/obj/source_bee/subprocess_posix.obj build/obj/source_bee/atomic_sync.obj build/obj/source_bee/setname.obj build/obj/source_bee/simplethread_posix.obj build/obj/source_bee/spinlock.obj build/obj/source_bee/file_handle.obj build/obj/source_bee/file_handle_linux.obj build/obj/source_bee/file_handle_posix.obj build/obj/source_bee/path_helper.obj build/obj/source_bee/version.obj build/obj/source_bee/lua_debugging.obj build/obj/source_bee/lua_epoll.obj build/obj/source_bee/lua_filesystem.obj build/obj/source_bee/lua_filewatch.obj build/obj/source_bee/lua_platform.obj build/obj/source_bee/lua_select.obj build/obj/source_bee/lua_serialization.obj build/obj/source_bee/lua_socket.obj build/obj/source_bee/lua_subprocess.obj build/obj/source_bee/lua_thread.obj build/obj/source_bee/lua_time.obj build/obj/source_bee/luaref.obj build/obj/source_lua/linit.obj build/obj/source_lua/onelua.obj -o build/bin/bootstrap -Wl,-E -static-libgcc -lm -ldl -lstdc++fs -pthread -Wl,-Bstatic -lstdc++ -Wl,-Bdynamic -s
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: Relocations in generic ELF (EM: 183)
lua-language-server> /nix/store/2j7ibxcx8lsmw9a6bajbinsvh8h7wipd-riscv64-unknown-linux-gnu-binutils-2.43.1/bin/riscv64-unknown-linux-gnu-ld: build/obj/source_bootstrap/main.obj: error adding symbols: file in wrong format
lua-language-server> collect2: error: ld returned 1 exit status
lua-language-server> [90/94] Link    Exe build/bin/lua-language-server
```
Looks like cross compiling lua-language-server is more complicated than it should be?
