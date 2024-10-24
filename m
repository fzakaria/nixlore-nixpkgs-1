From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 13:02:25 +0000
Message-ID: <350909.c2435237866@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2435237866
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, kinda solved. Works with these options passed to `native-image`:

```
      "-ENIX_BINTOOLS",
      "-ENIX_CC",
      "-ENIX_CFLAGS_COMPILE",
      "-ENIX_LDFLAGS",
      "-EbuildInputs",
      "-EcmakeFlags",
      "-EnativeBuildInputs",
      "-EpropagatedBuildInputs",
      "-EpropagatedNativeBuildInputs",
      "-ENIX_CC_WRAPPER_TARGET_HOST_aarch64_apple_darwin",
      "-ENIX_BINTOOLS_WRAPPER_TARGET_HOST_aarch64_apple_darwin",
      "-H:-CheckToolchain",
```

I think this should be somehow incorporated into `graalvm-ce` formula itself.
