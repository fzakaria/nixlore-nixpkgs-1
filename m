From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 12:39:11 +0000
Message-ID: <402086.c2835111814@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2835111814
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a locale issue
```
CliEvaluatorTest > eval file with non-ASCII name() FAILED
    java.nio.file.InvalidPathException: Malformed input or input contains unmappable characters: 🤬
        at java.base/sun.nio.fs.UnixPath.encode(UnixPath.java:129)
        at java.base/sun.nio.fs.UnixPath.<init>(UnixPath.java:76)
        at java.base/sun.nio.fs.UnixFileSystem.getPath(UnixFileSystem.java:312)
        at java.base/java.nio.file.Path.resolve(Path.java:516)
        at org.pkl.cli.CliEvaluatorTest.eval file with non-ASCII name(CliEvaluatorTest.kt:1503)
```
