From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-binary-wrapper: add cc to propagatedBuildInputs
Date: Mon, 27 May 2024 16:00:38 +0000
Message-ID: <311794.c2133766687@nixpkgs.nixlore.dev>
In-Reply-To: <311794@nixpkgs.nixlore.dev>
References: <311794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311794#issuecomment-2133766687
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be causing some weird side effects.  pkgsMusl.systemd no longer builds:

```
Command line: `clang /run/user/1008/tmp.WuVNjgdfHT/source/build/meson-private/tmpdd3qc57v/testfile.c -o /run/user/1008/tmp.WuVNjgdfHT/source/build/meson-private/tmpdd3qc57v/output.obj -c -D_FILE_OFFSET_BITS=64 -O0 -Werror=implicit-function-declaration -Werror=unknown-warning-option -Werror=unused-command-line-argument -Werror=ignored-optimization-argument -std=gnu11` -> 1
stderr:
clang: error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
```

Given that this is a stdenv rebuild, and it seems unlikely to me that it's something specific about pkgsMusl.systemd that's broken, I think we need to revert this before it makes its way into the next staging cycle and is no longer changeable until the next one.
