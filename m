From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ffmpeg-livepeer: init at 7.0.1; livepeer: 0.5.20 -> 0.8.0
Date: Fri, 08 Nov 2024 23:39:35 +0000
Message-ID: <354396.c2465904684@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396#issuecomment-2465904684
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354396`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- livepeer

  :white_check_mark: 7 packages built:

- ffmpeg-livepeer
- ffmpeg-livepeer.bin
- ffmpeg-livepeer.data
- ffmpeg-livepeer.dev
- ffmpeg-livepeer.doc
- ffmpeg-livepeer.lib
- ffmpeg-livepeer.man

Failed in `checkPhase` (btw I have sandbox enabled on my machine):
```log
# github.com/livepeer/lpms/ffmpeg
decoder.c:286:1: warning: non-void function does not return a value in all control paths [-Wreturn-type]
E1108 23:39:34.326309   15528 ai_http.go:472] Invalid auth type
E1108 23:39:34.327021   15528 ai_http.go:480] Invalid shared secret
E1108 23:39:34.327042   15528 handlers.go:1596] HTTP Response Error statusCode=401 err=invalid secret
E1108 23:39:34.327078   15528 ai_http.go:486] Error getting mime type mime: no media type
E1108 23:39:34.327179   15528 ai_http.go:486] Error getting mime type mime: no media type
E1108 23:39:34.327256   15528 ai_http.go:493] Could not parse task ID strconv.ParseInt: parsing "": invalid syntax
--- FAIL: TestAIWorkerResults_BadRequestType (0.00s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 66 [running]:
testing.tRunner.func1.2({0x1056518a0, 0x140006fc230})
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/testing/testing.go:1632 +0x1bc
testing.tRunner.func1()
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/testing/testing.go:1635 +0x334
panic({0x1056518a0?, 0x140006fc230?})
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/runtime/panic.go:785 +0x124
net/http/httptest.newLocalListener()
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewTLSServer({0x105987ba0, 0x140006fc1d0})
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/net/http/httptest/server.go:191 +0x28
github.com/livepeer/go-livepeer/server.TestAIWorkerResults_BadRequestType(0x14000b0dba0)
        /private/tmp/nix-build-livepeer-0.8.0.drv-0/source/server/ai_http_test.go:89 +0x168
testing.tRunner(0x14000b0dba0, 0x10597bb60)
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/testing/testing.go:1690 +0xe4
created by testing.(*T).Run in goroutine 1
        /nix/store/sc8n76lwg70fxcwnkxhqqfvfpvclqijy-go-1.23.2/share/go/src/testing/testing.go:1743 +0x314
FAIL    github.com/livepeer/go-livepeer/server  0.551s
FAIL
```
