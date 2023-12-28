From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Thu, 28 Dec 2023 17:40:12 +0000
Message-ID: <276997.rc1437803172@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1437675537@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1437675537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1437803172
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  buildInputs = [ jre giflib ];
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/share"
> +    cp -aR . "$out/share/${pname}/"
> +    cat > "$out/bin/${pname}" << EOF

@WolfangAukang I performed some tests with other Nix users. We are using Linux as host and it seems to work correctly. Are you using a different system? For example darwin-based?

UPDATE: I just asked a MacOS Sonoma (Apple M1) from a my friend and I installed nix by:
```sh
curl -L https://nixos.org/nix/install | sh
```
Then I proceeded to build the submitted `package.nix` (by changing platform `platforms = platforms.linux;` to `platforms = platforms.darwin;`) and after build by
```sh
nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
cd result/bin
./maltego

java is /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java
found java executable in PATH
pwd: file:/nix/store/bl2qc1ri3560yyk9fgf09k5fk55l06ci-maltego-4.6.0/share/maltego/maltego-ui/modules/ext/Java_Config_App.jar
install conf: /nix/store/bl2qc1ri3560yyk9fgf09k5fk55l06ci-maltego-4.6.0/share/maltego/etc/maltego.conf
install version: v4.6.0
user conf: /Users/myuser/Library/Application Support/maltego/v4.6.0/etc/maltego.conf
JAVA_HOME: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
current java: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home
/nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home VS /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2 (/nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home/bin/java)
/nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2 VS /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home (/nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home/bin/java)
trying path: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home
resource:com/paterva/maltego/java/config/jre/TestJDK.class -> /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1667778689119884267936279615792875/TestJDK.class
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/zulu-19.jdk/Contents/Home/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1667778689119884267936279615792875 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
 runtime: 19.0.2 x64 Azul Systems, Inc.
trying path: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1667778689119884267936279615792875 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
 runtime: 19.0.2 x64 Azul Systems, Inc.
runtimes: 2
selected java: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
Detecting appropriate heap size...
resource:com/paterva/maltego/java/config/mem/TestMem.class -> /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1479260620511656639036279705766458/TestMem.class
memOut: 17179869184
pm: 16384/16384
8292...
12338...
14361...
15372...
15878...
16131...
16257...
16320...
16352...
16368...
selected heap size: 12560
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1667778689119884267936279615792875 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
WARNING: package sun.awt.X11 not in java.desktop
WARNING: package com.sun.java.swing.plaf.gtk not in java.desktop
Config File path = /Users/myuser/Library/Application Support/maltego/v4.6.0/etc/maltego.conf
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
resource:com/paterva/maltego/java/config/jre/TestJDK.class -> /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1555049122847382886736282355130833/TestJDK.class
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1555049122847382886736282355130833 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
jdkhome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1555049122847382886736282355130833 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
jdkhome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1555049122847382886736282355130833 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
jdkhome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1555049122847382886736282355130833 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
jdkhome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1555049122847382886736282355130833 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
jdkhome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
canonical: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
javaHome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
executing: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2/bin/java -classpath /var/folders/qf/l7ch2kt97p92bj30rklm72r00000gn/T/temp1555049122847382886736282355130833 TestJDK, in: .
 result: 0
 command execution finished
 out: 19.0.2, 19.0.2+7, Azul Systems, Inc., Mac OS X, aarch64
jdkhome: /nix/store/zm4x21xj9hnfh1np41vknm2vqbh89v96-zulu19.32.13-ca-jdk-19.0.2
WARNING: A terminally deprecated method in java.lang.System has been called
WARNING: System::setSecurityManager has been called by org.netbeans.TopSecurityManager (file:/nix/store/bl2qc1ri3560yyk9fgf09k5fk55l06ci-maltego-4.6.0/share/maltego/platform/lib/boot.jar)
WARNING: Please consider reporting this to the maintainers of org.netbeans.TopSecurityManager
WARNING: System::setSecurityManager will be removed in a future release
```
and also in this case it seems to work correctly:
https://github.com/NixOS/nixpkgs/assets/83867734/2a566df0-c325-4c34-a7f5-ea449ac548cc
