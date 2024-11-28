From: "K-Finlay" <K-Finlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: fix cross builds
Date: Thu, 28 Nov 2024 01:23:48 +0000
Message-ID: <316001.c2505088644@nixpkgs.nixlore.dev>
In-Reply-To: <316001@nixpkgs.nixlore.dev>
References: <316001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316001#issuecomment-2505088644
X-GitHub-Login: K-Finlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to see these changes merged.
Cross-compiling Flutter is a sore point, and it would be amazing if this just worked (as is the case with other languages such as Rust and C++).

That being said, there is an issue when using the current implementation:
```bash
error: builder for '/nix/store/kvlb4hj7700905xgpsx1c3wq0c6n1zgk-flutter-wrapped-aarch64-unknown-linux-gnu-3.24.4.drv' failed with exit code 1;
       last 1 log lines:
       > error: executing '/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash': Argument list too long
```

I believe the issue is where `__spliced` is used.
```nix
in dart.override dartOverride // (lib.optionalAttrs (dart ? __spliced) { __spliced = lib.mapAttrs (_: dart: dart.override dartOverride) dart.__spliced; });
```
