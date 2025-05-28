From: "bioball" <bioball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Wed, 28 May 2025 21:23:59 +0000
Message-ID: <404324.c2917648772@nixpkgs.nixlore.dev>
In-Reply-To: <404324@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#issuecomment-2917648772
X-GitHub-Login: bioball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has to do with filesystem permissions; the build is trying to copy files into `/var/empty/Library`:

```
pkl> Caused by: java.nio.file.AccessDeniedException: /var/empty/Library
pkl>    at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:90)
pkl>    at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
pkl>    at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
pkl>    at java.base/sun.nio.fs.UnixFileSystemProvider.createDirectory(UnixFileSystemProvider.java:463)
pkl>    at java.base/java.nio.file.Files.createDirectory(Files.java:700)
pkl>    at java.base/java.nio.file.Files.createAndCheckIsDirectory(Files.java:808)
pkl>    at java.base/java.nio.file.Files.createDirectories(Files.java:794)
pkl>    at org.graalvm.truffle/com.oracle.truffle.polyglot.InternalResourceCache.installResource(InternalResourceCache.java:233)
pkl>    at org.graalvm.truffle/com.oracle.truffle.polyglot.InternalResourceCache.installRuntimeResource(InternalResourceCache.java:190)
pkl>    at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
pkl>    ... 23 more
```

Looking at this PR, I'm not sure where `/var/empty` is being set, but alternatively, you can also try giving it a directory that's writable.
