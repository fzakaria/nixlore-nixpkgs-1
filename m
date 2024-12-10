From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nodejs-${version}-source` is part of runtime closure of `bitwarden-cli` and `immich`
Date: Tue, 10 Dec 2024 23:18:25 +0000
Message-ID: <364059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364059
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The entire 400+ MB nodejs source tree is present in the runtime closure of `bitwarden-cli` and `immich`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build either package.
2. Inspect the closure via, say, `nix-tree`.

## Expected behavior

No source tree in a runtime closure, as I'm not really sure why it would need to be present?

## Screenshots

## Additional context

Grepped in the store for what might be referencing said store paths -

Examples for bw cli:
```
lib/node_modules/@bitwarden/clients/node_modules/argon2/build/libargon2.target.mk
42:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node \
43:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src \
44:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config \
45:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include \
46:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include \
47:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib \
48:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include
90:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node \
91:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src \
92:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config \
93:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include \
94:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include \
95:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib \
96:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include

lib/node_modules/@bitwarden/clients/node_modules/argon2/build/argon2.target.mk
50:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node \
51:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src \
52:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config \
53:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include \
54:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include \
55:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib \
56:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include \
105:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node \
106:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src \
107:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config \
108:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include \
109:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include \
110:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib \
111:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include \
```
Examples for immich:
```
node_modules/bcrypt/build-tmp-napi-v3/bcrypt_lib.target.mk
39:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node \
40:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src \
41:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config \
42:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include \
43:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include \
44:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib \
45:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include \
80:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node \
81:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src \
82:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config \
83:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include \
84:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include \
85:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib \
86:	-I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include \

node_modules/bcrypt/build-tmp-napi-v3/Release/.deps/Release/obj.target/nothing/node_modules/node-addon-api/nothing.o.d
1:cmd_Release/obj.target/nothing/node_modules/node-addon-api/nothing.o := gcc -o Release/obj.target/nothing/node_modules/node-addon-api/nothing.o ../node_modules/node-addon-api/nothing.c '-DNODE_GYP_MODULE_NAME=nothing' '-DUSING_UV_SHARED=1' '-DUSING_V8_SHARED=1' '-DV8_DEPRECATION_WARNINGS=1' '-D_GLIBCXX_USE_CXX11_ABI=1' '-D_LARGEFILE_SOURCE' '-D_FILE_OFFSET_BITS=64' '-D__STDC_FORMAT_MACROS' -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include  -fPIC -pthread -Wall -Wextra -Wno-unused-parameter -m64 -O3 -fno-omit-frame-pointer  -MMD -MF ./Release/.deps/Release/obj.target/nothing/node_modules/node-addon-api/nothing.o.d.raw   -c

node_modules/bcrypt/build-tmp-napi-v3/Release/.deps/Release/obj.target/bcrypt_lib/src/blowfish.o.d
1:cmd_Release/obj.target/bcrypt_lib/src/blowfish.o := g++ -o Release/obj.target/bcrypt_lib/src/blowfish.o ../src/blowfish.cc '-DNODE_GYP_MODULE_NAME=bcrypt_lib' '-DUSING_UV_SHARED=1' '-DUSING_V8_SHARED=1' '-DV8_DEPRECATION_WARNINGS=1' '-D_GLIBCXX_USE_CXX11_ABI=1' '-D_LARGEFILE_SOURCE' '-D_FILE_OFFSET_BITS=64' '-D__STDC_FORMAT_MACROS' '-D_GNU_SOURCE' '-DBUILDING_NODE_EXTENSION' -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/include/node -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/src -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/config -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/openssl/openssl/include -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/uv/include -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/zlib -I/nix/store/232x3pa84sv8ifvpa65b4q5nrx9z9393-nodejs-20.18.1-source/deps/v8/include -I/build/server/node_modules/bcrypt/node_modules/node-addon-api  -fPIC -pthread -Wall -Wextra -Wno-unused-parameter -m64 -O3 -fno-omit-frame-pointer -fno-rtti -std=gnu++17 -MMD -MF ./Release/.deps/Release/obj.target/bcrypt_lib/src/blowfish.o.d.raw   -c
```
## Metadata

Built on `master` (7413ed0368adf68a41bdf4b882505a82231fcbd1)

## Notify maintainers

@dotlambda as I believe you maintain both packages

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364059
