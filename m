From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-jdk: fix with structured attrs
Date: Thu, 17 Jul 2025 22:09:06 +0000
Message-ID: <425529.c3085670821@nixpkgs.nixlore.dev>
In-Reply-To: <425529@nixpkgs.nixlore.dev>
References: <425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425529#issuecomment-3085670821
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, perhaps my English is lacking.

> what alternative PR. What steps do you use to trigger the segfault ?

This PR https://github.com/NixOS/nixpkgs/pull/419026 fixes the JDK build too, but takes a slightly different approach.
You don't have to worry about the segfault -- it has nothing to do with your PR.

> what does that mean ? steps to reproduce ? Screenshot ?

This means that inside PyCharm you get the default X11 mouse pointer/cursor, while all other applications use whatever the user has set globally. 
It's an annoying bug/side effect. Back in the day, we had this problem with the patched binary of jetbrains-jcef-jdk, but once a user figured out how to build the Jetbrains JDK from source, the cursor problem disappeared.

To reproduce: just build an IDE for your favorite language and open a project with it. Look around source files/markdown readmes and notice weird cursor.

> why ? jetbrains.jdk does not build on current master and given the warning I had to disable in jetbrains.jdk-no-jcef-17 for it to build It's unlikely https://github.com/NixOS/nixpkgs/pull/425773 would be enough for it to build.

Again, to fix the build in master without any side effects or problems, I just added two lines above this line:
https://github.com/NixOS/nixpkgs/blob/62e0f05ede1da0d54515d4ea8ce9c733f12d9f08/pkgs/development/compilers/jetbrains-jdk/default.nix#L61
```
separateDebugInfo = false;
__structuredAttrs = false;
```
And it builds and works (just like K900 did with [openjdk8](https://github.com/NixOS/nixpkgs/pull/425561) to fix build)

My point is: it feels like what you're fixing here should normally be fixed in the original OpenJDK derivation first. For example, I don't understand why fontconfig is suddenly explicitly needed. It's in the buildInputs of the original OpenJDK and used to work, but now suddenly doesn't? It's just weird.


> the aarch64 failures are due to libxml2 having changed its soname from .so.2 to .so.16 so I won't fix those. I think this PR is ready.

This is fixed in the alternative PR.


In any case, I don't want to stop/nitpick anything. If people support merging either of two PRs, let it be so.
