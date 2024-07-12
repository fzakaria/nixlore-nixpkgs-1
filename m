From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Fri, 12 Jul 2024 08:01:21 +0000
Message-ID: <325527.c2225039759@nixpkgs.nixlore.dev>
In-Reply-To: <325527@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#issuecomment-2225039759
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this darwin/personal-specific issue should block this PR going forward. What do you guys think? And @brianmay was able to build on a darwin target so it should be possible I guess :smile:

One of many very similar stack-traces. I think this should be the culprit. Timeout with 600 seconds and `http.send` invocations. I've tried setting a github token via my nix.conf but so far to no avail... Old pulumi version:
```
goroutine 45806 [select]:
net.(*netFD).connect.func2()
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/fd_unix.go:118 +0x70
created by net.(*netFD).connect in goroutine 45859
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/fd_unix.go:117 +0x2b4

goroutine 46005 [IO wait]:
internal/poll.runtime_pollWait(0x128f81448, 0x77)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/runtime/netpoll.go:345 +0xa0
internal/poll.(*pollDesc).wait(0x14003f04200?, 0x0?, 0x0)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/internal/poll/fd_poll_runtime.go:84 +0x28
internal/poll.(*pollDesc).waitWrite(...)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/internal/poll/fd_poll_runtime.go:93
internal/poll.(*FD).WaitWrite(...)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/internal/poll/fd_unix.go:683
net.(*netFD).connect(0x14003f04200, {0x101464cd0, 0x14005878000}, {0x1004cce6c?, 0x101e545b8?}, {0x1014557a0?, 0x1400359e000?})
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/fd_unix.go:141 +0x560
net.(*netFD).dial(0x14003f04200, {0x101464cd0, 0x14005878000}, {0x101469ed0?, 0x0?}, {0x101469ed0, 0x14002d20480}, 0x1005dfa9c?)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/sock_posix.go:124 +0x300
net.socket({0x101464cd0, 0x14005878000}, {0x100f7b8d0, 0x3}, 0x2, 0x1, 0x100f7c1fd?, 0x0, {0x101469ed0, 0x0}, ...)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/sock_posix.go:70 +0x214
net.internetSocket({0x101464cd0, 0x14005878000}, {0x100f7b8d0, 0x3}, {0x101469ed0, 0x0}, {0x101469ed0, 0x14002d20480}, 0x1, 0x0, ...)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/ipsock_posix.go:154 +0xa4
net.(*sysDialer).doDialTCPProto(0x14001db0000, {0x101464cd0, 0x14005878000}, 0x0, 0x14002d20480, 0x0)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/tcpsock_posix.go:85 +0xb0
net.(*sysDialer).doDialTCP(...)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/tcpsock_posix.go:75
net.(*sysDialer).dialTCP(0x14000ec1498?, {0x101464cd0?, 0x14005878000?}, 0x10071d6c4?, 0x14000ec1458?)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/tcpsock_posix.go:71 +0x70
net.(*sysDialer).dialSingle(0x14001db0000, {0x101464cd0, 0x14005878000}, {0x10145e100, 0x14002d20480})
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/dial.go:651 +0x1ec
net.(*sysDialer).dialSerial(0x14001db0000, {0x101464cd0, 0x14005878000}, {0x140057f21a0?, 0x1, 0x140057f21a0?})
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/dial.go:616 +0x1a0
net.(*sysDialer).dialParallel(0x140057f2190?, {0x101464cd0?, 0x14005878000?}, {0x140057f21a0?, 0x4?, 0x100f7b8d0?}, {0x0?, 0x140053b0048?>
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/dial.go:517 +0x2a0
net.(*Dialer).DialContext(0x140002d8e00, {0x101464880, 0x101d7a980}, {0x100f7b8d0, 0x3}, {0x140053b0048, 0x12})
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/dial.go:508 +0x53c
net/http.(*Transport).dial(0x140017f2ea0?, {0x101464880?, 0x101d7a980?}, {0x100f7b8d0?, 0x14000c7c678?}, {0x140053b0048?, 0x14000c7cdb0?})
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/http/transport.go:1187 +0xdc
net/http.(*Transport).dialConn(0x101d01880, {0x101464880, 0x101d7a980}, {{}, 0x0, {0x14003ffcd80, 0x5}, {0x140053b0048, 0x12}, 0x0})
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/http/transport.go:1648 +0x61c
net/http.(*Transport).dialConnFor(0x101d01880, 0x14006142630)
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/http/transport.go:1485 +0x90
created by net/http.(*Transport).queueForDial in goroutine 45651
        /nix/store/05saqcgidraqmn4z82prsp7rbj9hjmwm-go-1.22.5/share/go/src/net/http/transport.go:1449 +0x380
FAIL    github.com/pulumi/pulumi/pkg/v3/engine/lifecycletest    600.963s
```

New build with `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 325527"`:
[log_pulumi_3.122.0.txt](https://github.com/user-attachments/files/16190522/log_pulumi_3.122.0.txt)

---

@brianmay But I should be able to use the github token in my nix.conf. Emphasis on should 😄
