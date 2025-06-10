From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: 0.3.4 -> 0.3.6
Date: Tue, 10 Jun 2025 19:43:45 +0000
Message-ID: <414963.c2960402465@nixpkgs.nixlore.dev>
In-Reply-To: <414963@nixpkgs.nixlore.dev>
References: <414963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414963#issuecomment-2960402465
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-linux CI:
```
[  5%] Building ASM object CMakeFiles/dynarec_native.dir/src/dynarec/arm64/arm64_lock.S.o
[  5%] Building C object CMakeFiles/native_pass1.dir/src/dynarec/arm64/dynarec_arm64_emit_tests.c.o
[  5%] Building C object CMakeFiles/interpreter.dir/src/emu/x64run67_32.c.o
/build/source/src/dynarec/arm64/arm64_lock.S: Assembler messages:
/build/source/src/dynarec/arm64/arm64_lock.S:125: Error: selected processor does not support `swpal x1,x0,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:145: Error: selected processor does not support `swpal w1,w0,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:165: Error: selected processor does not support `swpalh w1,w0,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:185: Error: selected processor does not support `swpalb w1,w0,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:208: Error: selected processor does not support `casal x2,x1,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:234: Error: selected processor does not support `casal w2,w1,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:261: Error: selected processor does not support `casal x2,x1,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:292: Error: selected processor does not support `casal w2,w1,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:320: Error: selected processor does not support `casal w2,w1,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:374: Error: selected processor does not support `swpal w1,wzr,[x0]'
/build/source/src/dynarec/arm64/arm64_lock.S:408: Error: selected processor does not support `crc32x w0,w0,x3'
/build/source/src/dynarec/arm64/arm64_lock.S:415: Error: selected processor does not support `crc32b w0,w0,w3'
make[2]: *** [CMakeFiles/dynarec_native.dir/build.make:243: CMakeFiles/dynarec_native.dir/src/dynarec/arm64/arm64_lock.S.o] Error 1
```

Will look further into this on my ARM hardware…

Edit: Should be resolved.
