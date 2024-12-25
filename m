From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.plugins: extend update script for source builds
Date: Wed, 25 Dec 2024 10:58:24 +0000
Message-ID: <366290.c2561836353@nixpkgs.nixlore.dev>
In-Reply-To: <366290@nixpkgs.nixlore.dev>
References: <366290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366290#issuecomment-2561836353
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the next step I want to add automation for source builds as well.

@theCapypara Here are some infomations that you can use:

* With the build number, we can prefetch the IntelliJ community and Android plugin source code, prefetching process should also give the updater script the unpacked source code path which will be used in subsequent points
* `.idea/kotlinc.xml` in the IntelliJ code specified the Kotlin version to use, both for compiler (this version or closer should be used to prevent issues like #367486 from happening) and JPS plugin classpath
  * Prefetch `https://cache-redirector.jetbrains.com/maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies/org/jetbrains/kotlin/kotlin-dist-for-ide/{version}/kotlin-dist-for-ide-{version}.jar` for compiler and `https://cache-redirector.jetbrains.com/maven.pkg.jetbrains.space/kotlin/p/kotlin/kotlin-ide-plugin-dependencies/org/jetbrains/kotlin/kotlin-jps-plugin-classpath/{version}/kotlin-jps-plugin-classpath-{version}.jar` for classpath
* Repositories URLs for building Maven root can be found in `.idea/jarRepositories.xml` in the IntelliJ code
* We should be able to reuse the `source/build_maven.py` file for prerecorded maven artefacts.

The only remaining issues:
* jps-bootstrap-repository still required a manual rebuild
* Restarter hash for whatever reason changes with the IntelliJ code, I think it's updated less frequently so maybe we can use a prerecorded hash?
