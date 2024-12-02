From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kotlin compiler can't find "class roots" when compiling with `gradle` and `jdk23` via `javaToolchains`
Date: Mon, 02 Dec 2024 07:53:01 +0000
Message-ID: <360954.c2510809500@nixpkgs.nixlore.dev>
In-Reply-To: <360954@nixpkgs.nixlore.dev>
References: <360954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360954#issuecomment-2510809500
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. I quickly compared the contents of both `jdk23` and `temurin-23-bin` on 62c435d93bf046a5396f3016472e8f7c8e2aed65:

Click to expand the output of...
<pre lang=bash>tree \
  -I '*.so' -I '*.h' -I '*.jmod' -I '*.properties' -I '*.policy' \
  -I '*.jsa' -I '*.dat' -I '*.template' -I 'legal' -I 'man1' \
  "$(nix path-info .\#jdk23)" \
  "$(nix path-info .\#temurin-bin-23)"</pre>
<pre>
/nix/store/wkyv98s8q4wqdzpjd34z4hk0lk8fmww5-openjdk-23.0.1+11
├── bin -> lib/openjdk/bin
├── include -> lib/openjdk/include
├── lib
│   ├── openjdk
│   │   ├── bin
│   │   │   ├── jar
│   │   │   ├── jarsigner
│   │   │   ├── java
│   │   │   ├── javac
│   │   │   ├── javadoc
│   │   │   ├── javap
│   │   │   ├── jcmd
│   │   │   ├── jconsole
│   │   │   ├── jdb
│   │   │   ├── jdeprscan
│   │   │   ├── jdeps
│   │   │   ├── jfr
│   │   │   ├── jhsdb
│   │   │   ├── jimage
│   │   │   ├── jinfo
│   │   │   ├── jlink
│   │   │   ├── jmap
│   │   │   ├── jmod
│   │   │   ├── jpackage
│   │   │   ├── jps
│   │   │   ├── jrunscript
│   │   │   ├── jshell
│   │   │   ├── jstack
│   │   │   ├── jstat
│   │   │   ├── jstatd
│   │   │   ├── jwebserver
│   │   │   ├── keytool
│   │   │   ├── rmiregistry
│   │   │   └── serialver
│   │   ├── conf
│   │   │   ├── management
│   │   │   │   └── jmxremote.access
│   │   │   ├── sdp
│   │   │   └── security
│   │   │       ├── java.security
│   │   │       └── policy
│   │   │           ├── limited
│   │   │           ├── README.txt
│   │   │           └── unlimited
│   │   ├── include
│   │   │   └── linux
│   │   ├── jmods
│   │   ├── lib
│   │   │   ├── classlist
│   │   │   ├── ct.sym
│   │   │   ├── jexec
│   │   │   ├── jfr
│   │   │   │   ├── default.jfc
│   │   │   │   └── profile.jfc
│   │   │   ├── jrt-fs.jar
│   │   │   ├── jspawnhelper
│   │   │   ├── jvm.cfg
│   │   │   ├── modules
│   │   │   ├── psfont.properties.ja
│   │   │   ├── security
│   │   │   │   ├── blocked.certs
│   │   │   │   └── cacerts
│   │   │   ├── server
│   │   │   └── src.zip
│   │   ├── man
│   │   └── release
│   └── src.zip -> openjdk/lib/src.zip
├── nix-support
│   ├── propagated-build-inputs
│   └── setup-hook
└── share
    └── man -> ../lib/openjdk/man
/nix/store/16ygp40ximgpl6iwg0vjral2kp1bqn52-temurin-bin-23.0.0
├── bin
│   ├── jar
│   ├── jarsigner
│   ├── java
│   ├── javac
│   ├── javadoc
│   ├── javap
│   ├── jcmd
│   ├── jconsole
│   ├── jdb
│   ├── jdeprscan
│   ├── jdeps
│   ├── jfr
│   ├── jhsdb
│   ├── jimage
│   ├── jinfo
│   ├── jlink
│   ├── jmap
│   ├── jmod
│   ├── jpackage
│   ├── jps
│   ├── jrunscript
│   ├── jshell
│   ├── jstack
│   ├── jstat
│   ├── jstatd
│   ├── jwebserver
│   ├── keytool
│   ├── rmiregistry
│   └── serialver
├── conf
│   ├── management
│   │   └── jmxremote.access
│   ├── sdp
│   └── security
│       ├── java.security
│       └── policy
│           ├── limited
│           ├── README.txt
│           └── unlimited
├── include
│   └── linux
├── jmods
├── lib
│   ├── classlist
│   ├── ct.sym
│   ├── jexec
│   ├── jfr
│   │   ├── default.jfc
│   │   └── profile.jfc
│   ├── jrt-fs.jar
│   ├── jspawnhelper
│   ├── jvm.cfg
│   ├── modules
│   ├── psfont.properties.ja
│   ├── security
│   │   ├── blocked.certs
│   │   └── cacerts
│   ├── server
│   └── src.zip
├── nix-support
│   ├── propagated-build-inputs
│   └── setup-hook
├── NOTICE
├── release
└── share
    └── man

43 directories, 98 files
</pre>

The output is structured differently, with `jdk23` using symlinks, and `jrt-fs.jar` is present. No obvious reason why it wouldn't work.

There's actually a chance that more standardized outputs, e.g. #312887 would help here...
