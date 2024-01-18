From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-session-manager-plugin: 1.2.536.0 -> 1.2.553.0
Date: Thu, 18 Jan 2024 12:30:29 +0000
Message-ID: <280379.c1898392006@nixpkgs.nixlore.dev>
In-Reply-To: <280379@nixpkgs.nixlore.dev>
References: <280379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280379#issuecomment-1898392006
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing on aarch64-darwin it seems:
```
Running phase: checkPhase
--- FAIL: TestOpenCloseWebSocketChannel (0.00s)
    websocketchannel_test.go:151: Starting test: TestOpenCloseWebSocketChannel
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted

goroutine 27 [running]:
testing.tRunner.func1.2({0x10326bc60, 0x14000118b40})
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/testing/testing.go:1545 +0x1c4
testing.tRunner.func1()
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/testing/testing.go:1548 +0x360
panic({0x10326bc60?, 0x14000118b40?})
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/runtime/panic.go:914 +0x218
net/http/httptest.newLocalListener()
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/net/http/httptest/server.go:71 +0xdc
net/http/httptest.NewUnstartedServer(...)
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/net/http/httptest/server.go:119
net/http/httptest.NewServer({0x1032e0428?, 0x1032de008})
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/net/http/httptest/server.go:106 +0x2c
github.com/aws/session-manager-plugin/src/communicator.TestOpenCloseWebSocketChannel(0x140001a41a0)
        /private/tmp/nix-build-ssm-session-manager-plugin-1.2.553.0.drv-4/go/src/github.com/aws/session-manager-plugin/src/communicator/websocketchannel_test.go:152 +0x64
testing.tRunner(0x140001a41a0, 0x1032ddf48)
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/testing/testing.go:1595 +0xe8
created by testing.(*T).Run in goroutine 1
        /nix/store/z6p2j8shdwi74kbm86jwdh03vxq91l0q-go-1.21.5/share/go/src/testing/testing.go:1648 +0x33c
FAIL    github.com/aws/session-manager-plugin/src/communicator  0.263s
FAIL
```
