From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Sun, 29 Oct 2023 21:14:50 +0000
Message-ID: <261889.c1784226963@nixpkgs.nixlore.dev>
In-Reply-To: <261889@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#issuecomment-1784226963
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been fiddling around with the new issue I found when trying to install a language for treesitter. Any suggestions on how to make the cc available at runtime or other solutions to this?

### Issue with output
```
❯ ./result/bin/syncat install python
Installing python...
Already up to date.
cargo:rerun-if-env-changed=CC_x86_64-unknown-linux-gnu
CC_x86_64-unknown-linux-gnu = None
cargo:rerun-if-env-changed=CC_x86_64_unknown_linux_gnu
CC_x86_64_unknown_linux_gnu = None
cargo:rerun-if-env-changed=HOST_CC
HOST_CC = None
cargo:rerun-if-env-changed=CC
CC = None
cargo:rerun-if-env-changed=CRATE_CC_NO_DEFAULTS
CRATE_CC_NO_DEFAULTS = None
DEBUG = None
CARGO_CFG_TARGET_FEATURE = None
cargo:rerun-if-env-changed=CFLAGS_x86_64-unknown-linux-gnu
CFLAGS_x86_64-unknown-linux-gnu = None
cargo:rerun-if-env-changed=CFLAGS_x86_64_unknown_linux_gnu
CFLAGS_x86_64_unknown_linux_gnu = None
cargo:rerun-if-env-changed=HOST_CFLAGS
HOST_CFLAGS = None
cargo:rerun-if-env-changed=CFLAGS
CFLAGS = None
running: "cc" "-O3" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-shared" "-I" "/home/mikael/.config/syncat/languages/tree-sitter-python/src" "-o" "/tmp/syncat.g0plOac937Fo/78e87c7aacfb70a2-scanner.o" "-c" "/home/mikael/.config/syncat/languages/tree-sitter-python/src/scanner.c"


error occurred: Failed to find tool. Is `cc` installed?
```
