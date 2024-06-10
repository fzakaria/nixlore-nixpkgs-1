From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: 2.9.7 -> 3.0.2
Date: Mon, 10 Jun 2024 23:13:20 +0000
Message-ID: <318848.c2159461152@nixpkgs.nixlore.dev>
In-Reply-To: <318848@nixpkgs.nixlore.dev>
References: <318848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318848#issuecomment-2159461152
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same error as in https://logs.ofborg.org/?key=nixos/nixpkgs.318848&attempt_id=77671499-f448-4233-a327-acbec774c521 locally. Possible relevant part of log:
```
vm-test-run-haproxy> client: must succeed: curl -f http://server/metrics
vm-test-run-haproxy> client #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
vm-test-run-haproxy> client #                                  Dload  Upload   Total   Spent    Left  Speed
vm-test-run-haproxy> server # [    7.149350] haproxy[1035]: 192.168.1.1:35780 [10/Jun/2024:23:10:47.073] http http/<PROMEX> 0/0/0/0/+0 200 +14761 - - LR-- 1/1/0/0/0 0/0 "GET /metrics HTTP/1.1" 0/-/-/-/0 -/-/-
vm-test-run-haproxy> server # [    7.243285] haproxy[1035]: segfault at 98 ip 00000000005b79a1 sp 00007ffd1704abf0 error 4 in haproxy[432000+284000] likely on CPU 0 (core 0, socket 0)
vm-test-run-haproxy> server # [    7.244545] Code: 81 ec 38 01 00 00 89 54 24 0c 64 48 8b 04 25 28 00 00 00 48 89 84 24 28 01 00 00 48 8b 46 08 48 89 0b 48 c7 43 08 08 00 00 00 <4c> 8b a8 98 00 00 00 31 c0 4d 85 ed 74 08 4c 89 ef e8 d9 ae e7 ff
vm-test-run-haproxy> server # [    7.176078] systemd[1]: Created slice Slice /system/systemd-coredump.
vm-test-run-haproxy> server # [    7.183208] systemd[1]: Started Process Core Dump (PID 1085/UID 0).
vm-test-run-haproxy> server # [    7.373852] systemd-coredump[1086]: Process 1035 (haproxy) of user 998 dumped core.
```
