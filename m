From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbang: add support for custom extra packages
Date: Sun, 25 May 2025 21:36:14 +0000
Message-ID: <384039.c2908098448@nixpkgs.nixlore.dev>
In-Reply-To: <384039@nixpkgs.nixlore.dev>
References: <384039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384039#issuecomment-2908098448
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm finding that `jbang export native hello.java` is failing with:

```
[1/8] Initializing...                                                                                    (0.0s @ 0.15GB)
Error: Default native-compiler executable 'cc' not found via environment variable PATH
Error: To prevent native-toolchain checking provide command-line option -H:-CheckToolchain
Internal exception: com.oracle.svm.core.util.UserError$UserException: Default native-compiler executable 'cc' not found via environment variable PATH
To prevent native-toolchain checking provide command-line option -H:-CheckToolchain
```

Setting `-H:-CheckToolchain` does not make the error go away. The same command works with `jbang` installed via SDKMAN!.

I am using the current `unstable` branch with JBang 0.126.1. The version of JBang installed by SDKMAN! is the same.

I'm hoping this PR would make it easy/possible to add `cc` to JBang's path.
