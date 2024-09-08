From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protobuf: protobuf_25 -> protobuf_28
Date: Sun, 08 Sep 2024 09:45:22 +0000
Message-ID: <338885.c2336619549@nixpkgs.nixlore.dev>
In-Reply-To: <338885@nixpkgs.nixlore.dev>
References: <338885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338885#issuecomment-2336619549
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7cdaa0b80c9da64b2acb6cc8e8f73d2f4489aaeb `protobuf: protobuf_25 -> protobuf_28` broke `protobufc` build in` staging` as:

```
$ nix build --no-link github:NixOS/nixpkgs/staging#protobufc -L
...
protobuf-c> Running phase: buildPhase
protobuf-c> build flags: SHELL=/nix/store/b4vbmd1dknwxvzm5sswcd87w4a76wdsm-bash-5.2p32/bin/bash
protobuf-c>   GEN      protobuf-c/protobuf-c.pb.cc
protobuf-c>   CXX      protoc-c/protoc_gen_c-c_bytes_field.o
protobuf-c> In file included from protoc-c/c_bytes_field.cc:64:
protobuf-c> ./protoc-c/c_helpers.h: In function 'int google::protobuf::compiler::c::FieldSyntax(const google::protobuf::FieldDescriptor*)':
protobuf-c> ./protoc-c/c_helpers.h:179:46: error: 'class google::protobuf::FileDescriptorLegacy' has no member named 'syntax'
protobuf-c>   179 |   return FileDescriptorLegacy(field->file()).syntax() == FileDescriptorLegacy::SYNTAX_PROTO3 ? 3 : 2;
protobuf-c>       |                                              ^~~~~~
protobuf-c> ./protoc-c/c_helpers.h:179:80: error: 'SYNTAX_PROTO3' is not a member of 'google::protobuf::FileDescriptorLegacy'
protobuf-c>   179 |   return FileDescriptorLegacy(field->file()).syntax() == FileDescriptorLegacy::SYNTAX_PROTO3 ? 3 : 2;
protobuf-c>       |                                                                                ^~~~~~~~~~~~~
protobuf-c> make: *** [Makefile:1567: protoc-c/protoc_gen_c-c_bytes_field.o] Error 1
```
