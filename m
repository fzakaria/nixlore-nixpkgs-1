From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: pin jdk version to jdk17
Date: Thu, 21 Mar 2024 09:21:08 +0000
Message-ID: <297556.c2011719811@nixpkgs.nixlore.dev>
In-Reply-To: <297556@nixpkgs.nixlore.dev>
References: <297556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297556#issuecomment-2011719811
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @TomaSajt, 

Thanks for your attempt at this. As I noted in #297180, I don't think this is the right approach.

This fixes the problem for your specific environment, where Gradle 7.4 is used, but I believe it will be a brittle solution because in the end, at runtime, the version of `gradle` being used comes from the global environment and is not specified in the package.

Furthermore, it seems like this package is already going to break as soon as `jdk` is updated to point to `jdk21`, since [jdt.ls doesn't support Java 21 yet](https://github.com/eclipse-jdtls/eclipse.jdt.ls/issues?q=is%3Aopen+is%3Aissue+label%3A%22java+21%22). 

So firstly, I think we should hardcode the Java version to `jdk19`. For users who want to override this, `jdt-language-server.override { jdk19 = jdk17; })` is kind of confusing, so I wonder if it would be better to define this input attrset with `java ? jdk19` so the override looks cleaner?

The incompatibility with Gradle is a bit trickier, but I think there is a solution there as well. [jdtls.py](https://github.com/eclipse-jdtls/eclipse.jdt.ls/blob/master/org.eclipse.jdt.ls.product/scripts/jdtls.py) does not setup Gradle explicitly, jdt.ls starts it internally (and if needed, will download it). I think if we use `makeWrapper the/path/to/jdtls.py --set GRADLE_HOME "${gradle7}/lib/gradle" on the `jdtls.py` script, that would do the trick.

What do you think?
