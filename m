From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk24: openjdk-24.0.1+9 build failure on java.lang.IllegalArgumentException duplicate element jdk.jsobject
Date: Wed, 03 Jun 2026 06:34:32 +0000
Message-ID: <412283.c4609725265@nixpkgs.nixlore.dev>
In-Reply-To: <412283@nixpkgs.nixlore.dev>
References: <412283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-4609725265
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this build failure still exists with `openjdk-25.0.4+1`:

```
Updating images/sec-bin.zip
Compiling up to 4 files for COMPILE_CREATE_SYMBOLS
Compiling up to 4 files for COMPILE_CREATE_SYMBOLS
Error occurred during initialization of boot layer
java.lang.ExceptionInInitializerError
Caused by: java.lang.IllegalArgumentException: duplicate element: jdk.jsobject
make[3]: *** [modules/jdk.compiler/Gendata.gmk:60: /build/source/build/linux-x86_64-server-release/buildtools/create_symbols_javac/_the.COMPILE_CREATE_SYMBOLS_batch] Error 1
make[2]: *** [make/Main.gmk:136: jdk.compiler-gendata] Error 2
make[2]: *** Waiting for unfinished jobs....

ERROR: Build failed for target 'images' in configuration 'linux-x86_64-server-release' (exit code 2)
Stopping javac server

=== Output from failing command(s) repeated here ===
* For target buildtools_create_symbols_javac__the.COMPILE_CREATE_SYMBOLS_batch:
Error occurred during initialization of boot layer
java.lang.ExceptionInInitializerError
Caused by: java.lang.IllegalArgumentException: duplicate element: jdk.jsobject

* All command lines available in /build/source/build/linux-x86_64-server-release/make-support/failure-logs.
=== End of repeated output ===
```
