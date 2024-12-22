From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-go-grpc: adopt
Date: Sun, 22 Dec 2024 11:48:36 +0000
Message-ID: <365488.c2558428166@nixpkgs.nixlore.dev>
In-Reply-To: <365488@nixpkgs.nixlore.dev>
References: <365488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365488#issuecomment-2558428166
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365488`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opensnitch

  :white_check_mark: 4 packages built:

- cunicu
- local-ai
- protoc-gen-go-grpc
- secretscanner

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- protoc-gen-go-grpc

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- protoc-gen-go-grpc

---

opensnitch is a regression and fails like this:
```
       > Building subPackage .
       > # github.com/evilsocket/opensnitch/daemon/ui/protocol
       > ui/protocol/ui_grpc.pb.go:19:16: undefined: grpc.SupportPackageIsVersion9
       > ui/protocol/ui_grpc.pb.go:36:63: type instantiation requires go1.18 or later (-lang was set to go1.17; check go.mod)
       > ui/protocol/ui_grpc.pb.go:36:68: undefined: grpc.BidiStreamingClient
       > ui/protocol/ui_grpc.pb.go:78:81: type instantiation requires go1.18 or later (-lang was set to go1.17; check go.mod)
       > ui/protocol/ui_grpc.pb.go:89:31: type instantiation requires go1.18 or later (-lang was set to go1.17; check go.mod)
       > ui/protocol/ui_grpc.pb.go:89:36: undefined: grpc.BidiStreamingClient
       > ui/protocol/ui_grpc.pb.go:108:16: type instantiation requires go1.18 or later (-lang was set to go1.17; check go.mod)
       > ui/protocol/ui_grpc.pb.go:108:21: undefined: grpc.BidiStreamingServer
       > ui/protocol/ui_grpc.pb.go:215:31: type instantiation requires go1.18 or later (-lang was set to go1.17; check go.mod)
       > ui/protocol/ui_grpc.pb.go:215:36: undefined: grpc.BidiStreamingServer
       > ui/protocol/ui_grpc.pb.go:78:81: too many errors
```
