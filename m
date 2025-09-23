From: "Squalmals" <Squalmals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdk24: openjdk-24.0.1+9 build failure on java.lang.IllegalArgumentException duplicate element jdk.jsobject
Date: Tue, 23 Sep 2025 23:32:39 +0000
Message-ID: <412283.c3325887652@nixpkgs.nixlore.dev>
In-Reply-To: <412283@nixpkgs.nixlore.dev>
References: <412283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412283#issuecomment-3325887652
X-GitHub-Login: Squalmals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to solve this issue in my dev env flake by using `wrapProgram` from makeWrapper to wrap the java and javac binaries with the `--upgrade-module-path` argument mentioned in the [JFX24 release notes page](https://github.com/openjdk/jfx24u/blob/master/doc-files/release-notes-24.md#the-jdkjsobject-module-is-now-included-with-javafx) linked by @msgilligan . With this workaround, JDK24 compiles correctly with JFX support.

```
jdkWithFX = pkgs.jdk24.overrideAttrs (old: {
        enableJavaFX = true;
        buildInputs = old.buildInputs ++ [ pkgs.makeWrapper ];
        postFixup = ''
          wrapProgram $out/bin/java \
            --add-flags "--upgrade-module-path ${pkgs.openjfx24}/lib"
          wrapProgram $out/bin/javac \
            --add-flags "--upgrade-module-path ${pkgs.openjfx24}/lib"
        '';
      });
```
