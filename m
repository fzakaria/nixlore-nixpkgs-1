From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang: skip the `-nostdlibinc` patch on Darwin; ld64: search standard library locations
Date: Thu, 24 Oct 2024 08:26:40 +0000
Message-ID: <349555.r2391704132@nixpkgs.nixlore.dev>
In-Reply-To: <349555@nixpkgs.nixlore.dev>
References: <349555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349555#pullrequestreview-2391704132
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

zed-editor now builds fine on darwin without the `NIX_CFLAGS_COMPILE = "-F${apple-sdk_15.sdkroot}/System/Library/Frameworks";` workaround for rust-bindgen 🥳 

```
┏━ Dependency Graph:
┃    ┌─ ✔ blade-util-0.1.0 ⏱ 1s
┃    ├─ ✔ blade-macros-0.3.0 ⏱ 1s
┃    ├─ ✔ tree-sitter-gowork-0.0.1
┃    ├─ ✔ tree-sitter-heex-0.0.1
┃    ├─ ✔ xim-ctext-0.3.0
┃    ├─ ✔ tree-sitter-md-0.3.2
┃    ├─ ✔ xim-0.4.0
┃    ├─ ✔ xim-parser-0.2.1
┃    ├─ ✔ xkbcommon-0.7.0
┃    ├─ ✔ tree-sitter-yaml-0.6.1 ⏱ 8s
┃ ┌─ ✔ cargo-vendor-dir ⏱ 34s
┃ ├─ ✔ cargo-bundle-unstable-2023-08-18 ⏱ 2m46s
┃ ├─ ✔ cargo-about-0.6.4 ⏱ 3m47s
┃ ✔ zed-editor-0.157.5 ⏱ 41m5s
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 1903 │ ⏸ 0 │ Finished at 08:30:05 after 11h24m32s
```

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
