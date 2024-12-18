From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle fetchDeps is platform-dependent
Date: Wed, 18 Dec 2024 05:00:28 +0000
Message-ID: <365375.c2550342394@nixpkgs.nixlore.dev>
In-Reply-To: <365375@nixpkgs.nixlore.dev>
References: <365375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365375#issuecomment-2550342394
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot find any reference to these properties in the gradle manual

Gradle itself is a Java application that *mostly* doesn't have any platform-dependent behavior. Whenever there is platform-dependent behavior, it's the build scripts checking env vars and etc to figure out what dependencies to pick, what code to build, etc.

`os.name` and friends are system properties, see [Java docs](https://docs.oracle.com/javase/tutorial/essential/environment/sysprop.html). However, it doesn't mean this is how os detection is always done in Gradle. See, for example, [SIGNALD_TARGET](https://gitlab.com/signald/signald/-/blob/1583b4dfeaeec08bc34653ee55bf66731a2c6f75/build.gradle#L23) env var.

In case of OpenJFX, the official way is to use the OpenJFX plugin (which uses [this](https://github.com/trustin/os-maven-plugin/blob/master/src/main/java/kr/motd/maven/os/Detector.java)), but it's often done manually (don't have the time to dig for examples so [here's one from OpenJFX issues](https://github.com/openjfx/javafx-gradle-plugin/issues/94#issuecomment-754879310)).

Gradle itself uses `uname` behind the scenes (and signald above uses the Gradle implementation unless you override the env var), falling back to system properties.

In essence, `os.name`-like properties is the closest we have to overriding the OS, but it's not necessary unless the Gradle program uses native libs, and it's not sufficient unless you've looked at the build script and confirmed it.
