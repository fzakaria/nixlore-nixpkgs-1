From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jdt-language-server fails to initialize Gradle workspace
Date: Fri, 22 Mar 2024 22:57:50 +0000
Message-ID: <297180.c2016056024@nixpkgs.nixlore.dev>
In-Reply-To: <297180@nixpkgs.nixlore.dev>
References: <297180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297180#issuecomment-2016056024
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you noted, you are using Gradle 7.4.2 which only only supports up to JDK 17. Gradle 7.6 [adds support for JDK 19](https://docs.gradle.org/7.6/release-notes.html "https://docs.gradle.org/7.6/release-notes.html").
>
> So the problem here isn't that the package should be using JDK 17, it's 
that the runtime is impure because it uses the environment (in your case
 `/home/mykola/.gradle/caches/7.4.2/...`) instead of a fixed gradle version.

@matt-snider , sorry for late follow-up. Honestly, I was not sure why folder name is `7.4.2`.  `gradle` (that I mentioned) for `nixos-23.11` (at least revision I'm on) uses 8.4.  
But after checking I think it is just bundled with Eclipse JDT

```console
zsh% find /nix/store/15dvj1sywr30z2j9ffdh07kgy75jr010-jdt-language-server-1.26.0 | rg gradle
/nix/store/15dvj1sywr30z2j9ffdh07kgy75jr010-jdt-language-server-1.26.0/share/java/plugins/org.gradle.toolingapi_7.4.2.v20220712-0930-s.jar
```

> I think you are not actually using the current jdt.ls package. I see that because you are executing `jdt-language-server` and this changed in PR [#279285](https://github.com/NixOS/nixpkgs/pull/279285 "https://github.com/NixOS/nixpkgs/pull/279285"). So actually, the PR from [@TomaSajt](https://github.com/TomaSajt "https://github.com/TomaSajt") cannot address your issue unless you upgrade.

Yes. Thank you. I just faced some other issues during upgrade to more recent revision that I need to look into.

With this issue I mostly wanted to share my findings about the fact that use of  `jdk` with Eclipse JDT without any other modifications may suffer from reducing functionality. Pinning dependency is only one thought I came up with.
