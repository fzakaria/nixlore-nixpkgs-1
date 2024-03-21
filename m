From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server fails to initialize Gradle workspace
Date: Thu, 21 Mar 2024 09:01:52 +0000
Message-ID: <297180.c2011681461@nixpkgs.nixlore.dev>
In-Reply-To: <297180@nixpkgs.nixlore.dev>
References: <297180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297180#issuecomment-2011681461
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt  From the [eclipse.jdt.ls README](https://github.com/eclipse-jdtls/eclipse.jdt.ls/blob/master/README.md), as you noted it says 

> Supports compiling projects from Java 1.5 through 19

However this isn't any indication of what version the JDK running jdt.ls needs to be. That is mentioned further down under "Requirements":

> The language server requires a runtime environment of Java 17 (at a minimum) to run

So Java 19 should work fine. 

> Unsupported class file major version 63

@ony As you noted, you are using Gradle 7.4.2 which only only supports up to JDK 17. Gradle 7.6 [adds support for JDK 19](https://docs.gradle.org/7.6/release-notes.html).

So the problem here isn't that the package should be using JDK 17, it's that the runtime is impure because it uses the environment (in your case `/home/mykola/.gradle/caches/7.4.2/...`) instead of a fixed gradle version.

@TomaSajt I think the right approach here would be to modify this package to ensure `jdk19` is used (not `jdk` because then it will break as soon as `jdk` points to v21) _and_ the ensure the right Gradle version is being used. 

I'm going to comment in your PR #297556 with more thoughts.
