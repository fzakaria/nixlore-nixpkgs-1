From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Wed, 30 Apr 2025 17:58:02 +0000
Message-ID: <366929.c2842851547@nixpkgs.nixlore.dev>
In-Reply-To: <366929@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#issuecomment-2842851547
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a random machine:

```
nix-repl> lib.getVersion pkgs.openjdk23
"23.0.1+11"
```
Which in nix `lib.versions` speak you might call `major.minor.patch+build`


The `java.version` property is said to be the 'JRE version number', which since JDK 10 (ref 1) conform to this format: https://docs.oracle.com/en/java/javase/24/docs/api/java.base/java/lang/Runtime.Version.html#verStr

(ref 1: https://docs.oracle.com/en/java/javase/11/install/version-string-format.html)

So, if we want to compare the whole version string (minus the +build part), then shouldn't the 'detects-toolchains' compare the `major.minor.patch` from the nix jdk package against the output of `System.out.println(System.getProperty("java.version"));`?

Otherwise, if we only want to compare the major version, we could print `Runtime.version().feature()`?
