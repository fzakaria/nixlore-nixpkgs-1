From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: 4.3.2 -> 4.3.5
Date: Sat, 26 Apr 2025 09:48:43 +0000
Message-ID: <401904.c2832000942@nixpkgs.nixlore.dev>
In-Reply-To: <401904@nixpkgs.nixlore.dev>
References: <401904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401904#issuecomment-2832000942
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails to build on x86_64-linux
> End of build log
> 
> Edit: also fails on aarch64-linux with the same message, how did you build it?

Triggered the build before going to sleep. The check mark was premature, I'm getting the same error.

This is the offending commit, and I don't see why it was introduced:

https://github.com/ente-io/ente/commit/b3ba9a6aa7c1db827291ab971203c2998d76101e

As so often with ente-auth, the PR that introduced this commit has no description at all why Linux would require JNI to bump the minimum macOS target:

https://github.com/ente-io/ente/pull/5432

Edit: reverting the commit still results in the same error, investigating some more...
Edit 2: while adding the jdk to build inputs does fix the build, it also results in a runtime dependency on the JDK because of `app/ente-auth/lib/libdartjni.so`, so if we can somehow rip it out entirely, that would still be preferable
Edit 3: it's a transitive dependency of [native_dio_adapter](https://pub.dev/packages/native_dio_adapter), which ente-auth now uses for HTTP requests, but it states that it "uses the native http implementation on macOS, iOS and Android" but "other platforms still use the Dart http stack", so it seems that JNI is only required because of Android
Edit 4: removing `$out/app/ente-auth/lib/libdartjni.so` after the build at least solves the unnecessary runtime dependency as the resulting application itself does not seem to depend on it, but maybe we can still get rid of the unnecessary build time dependency
