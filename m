From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peergos: init at 0.14.1
Date: Tue, 23 Jan 2024 16:45:46 +0000
Message-ID: <282470.c1906483648@nixpkgs.nixlore.dev>
In-Reply-To: <282470@nixpkgs.nixlore.dev>
References: <282470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282470#issuecomment-1906483648
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, I get roughly the same result when running in an `x86_64-linux` VM. Not sure why the difference, but I am generally able to test linux builds this way.
```
building '/nix/store/rf62567p9r7hrip2m39b6hkn7z65phbj-peergos-0.14.1.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Couldn't load native crypto library at /nix/store/dg9zs7rkhi801wyaibm31vbn2w30c8m0-peergos-0.14.1/share/peergos/native-lib/libtweetnacl.so, using pure Java version...
To use the native linux-x86-64 crypto implementation use option -Djava.library.path=native-lib
java.lang.IllegalStateException: /var/empty/.peergos/peergos.0.log.lck
        at peergos.server.util.Logging.init(Logging.java:77)
        at peergos.server.util.Logging.init(Logging.java:38)
        at peergos.server.Command.main(Command.java:74)
        at peergos.server.Main.main(Main.java:906)
Caused by: java.nio.file.NoSuchFileException: /var/empty/.peergos/peergos.0.log.lck
        at java.base/sun.nio.fs.UnixException.translateToIOException(UnixException.java:92)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:106)
        at java.base/sun.nio.fs.UnixException.rethrowAsIOException(UnixException.java:111)
        at java.base/sun.nio.fs.UnixFileSystemProvider.newFileChannel(UnixFileSystemProvider.java:181)
        at java.base/java.nio.channels.FileChannel.open(FileChannel.java:304)
        at java.base/java.nio.channels.FileChannel.open(FileChannel.java:363)
        at java.logging/java.util.logging.FileHandler.openFiles(FileHandler.java:512)
        at java.logging/java.util.logging.FileHandler.<init>(FileHandler.java:451)
        at java.logging/java.util.logging.FileHandler.<init>(FileHandler.java:409)
        at peergos.server.util.Logging.init(Logging.java:60)
        ... 3 more
error: builder for '/nix/store/rf62567p9r7hrip2m39b6hkn7z65phbj-peergos-0.14.1.drv' failed with exit code 255
```
