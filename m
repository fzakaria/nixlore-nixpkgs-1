From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renovate: Fix ShellCheck issue
Date: Sun, 12 Jan 2025 09:37:27 +0000
Message-ID: <373131.c2585660817@nixpkgs.nixlore.dev>
In-Reply-To: <373131@nixpkgs.nixlore.dev>
References: <373131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373131#issuecomment-2585660817
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My runs of `nix-build -A nixosTests.renovate` got stuck in a loop, with the last two lines repeating seemingly indefinitely:

```
machine # [   11.548947] gitea[878]: 2025/01/12 09:38:01 ...s/graceful/server.go:50:NewServer() [I] Starting new Web server: tcp:0.0.0.0:3000 on PID: 878
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run 'systemctl status backdoor.service'.
```

So:

@ofborg test renovate
