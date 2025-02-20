From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: 0.174.5 -> 0.174.6
Date: Thu, 20 Feb 2025 21:44:46 +0000
Message-ID: <383717.c2672755699@nixpkgs.nixlore.dev>
In-Reply-To: <383717@nixpkgs.nixlore.dev>
References: <383717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383717#issuecomment-2672755699
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting an error when building the editor, it seems to expect clang:
```
cargoBuildHook flags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release --package=zed --package=cli --package=remote_server
   Compiling proc-macro2 v1.0.93
   Compiling unicode-ident v1.0.14
   Compiling serde v1.0.217
   Compiling libc v0.2.169
   Compiling typeid v1.0.2
   Compiling cfg-if v1.0.0
   Compiling shlex v1.3.0
   Compiling autocfg v1.4.0
   Compiling itoa v1.0.14
   Compiling memchr v2.7.4
   Compiling once_cell v1.20.3
   Compiling version_check v0.9.5
   Compiling foldhash v0.1.3
   Compiling equivalent v1.0.1
error: linker `clang` not found
  |
  = note: No such file or directory (os error 2)

   Compiling anyhow v1.0.95
error: could not compile `typeid` (build script) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
error: could not compile `serde` (build script) due to 1 previous error
error: could not compile `proc-macro2` (build script) due to 1 previous error
error: could not compile `libc` (build script) due to 1 previous error
error: could not compile `libc` (build script) due to 1 previous error
error: could not compile `anyhow` (build script) due to 1 previous error
```
--------------------------------------

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383717`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- zed-editor
- zed-editor.remote_server
