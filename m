From: "ealap" <ealap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Wed, 28 May 2025 19:47:41 +0000
Message-ID: <404324.c2917438291@nixpkgs.nixlore.dev>
In-Reply-To: <404324@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#issuecomment-2917438291
X-GitHub-Login: ealap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the error is happening when Truffle is trying to copy a native library onto the host machine.
> 
> Try adding these CLI flags when calling into `./gradlew`:
> 
> ```
> -Dpkl.native-Dpolyglotimpl.AttachLibraryFailureAction=ignore -Dpkl.native-Dtruffle.UseFallbackRuntime=true
> ```
> 
> Might also be good to add `-Dpkl.native-H:-CopyLanguageResources`.

Thanks @bioball! Unfortunately, it still fails on the same error message. I wonder it only happens on macos.
