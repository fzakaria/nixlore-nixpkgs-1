From: "bioball" <bioball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Tue, 27 May 2025 20:51:55 +0000
Message-ID: <404324.c2914011154@nixpkgs.nixlore.dev>
In-Reply-To: <404324@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#issuecomment-2914011154
X-GitHub-Login: bioball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the error is happening when Truffle is trying to copy a native library onto the host machine.

Try adding these CLI flags when calling into `./gradlew`:

```
-Dpkl.native-Dpolyglotimpl.AttachLibraryFailureAction=ignore -Dpkl.native-Dtruffle.UseFallbackRuntime=true
```

Might also be good to add `-Dpkl.native-H:-CopyLanguageResources`.
