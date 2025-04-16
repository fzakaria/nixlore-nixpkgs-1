From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ax25/{axports,axlisten}: init
Date: Wed, 16 Apr 2025 15:59:39 +0000
Message-ID: <399020.c2810034297@nixpkgs.nixlore.dev>
In-Reply-To: <399020@nixpkgs.nixlore.dev>
References: <399020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399020#issuecomment-2810034297
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

confirmed, tests pass. pasted relevant bits of the output below.
```
vm-test-run-ax25Simple> (finished: waiting for unit ax25-mock-ether.service, in 7.86 seconds)
vm-test-run-ax25Simple> node1: must succeed: lsmod | grep ax25
vm-test-run-ax25Simple> (finished: must succeed: lsmod | grep ax25, in 0.02 seconds)
vm-test-run-ax25Simple> node1: waiting for unit ax25-axports.target
vm-test-run-ax25Simple> (finished: waiting for unit ax25-axports.target, in 0.05 seconds)
vm-test-run-ax25Simple> node1: waiting for unit axlisten.service
vm-test-run-ax25Simple> (finished: waiting for unit axlisten.service, in 0.04 seconds)
vm-test-run-ax25Simple> node1: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured"
vm-test-run-ax25Simple> (finished: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured", in 0.02 seconds)
vm-test-run-ax25Simple> node2: starting vm
vm-test-run-ax25Simple> mke2fs 1.47.2 (1-Jan-2025)
vm-test-run-ax25Simple> node2: QEMU running (pid 46)
vm-test-run-ax25Simple> node3: starting vm
vm-test-run-ax25Simple> mke2fs 1.47.2 (1-Jan-2025)
vm-test-run-ax25Simple> node3: QEMU running (pid 68)
vm-test-run-ax25Simple> node2: must succeed: lsmod | grep ax25
vm-test-run-ax25Simple> node2: waiting for the VM to finish booting
vm-test-run-ax25Simple> node2: Guest shell says: b'Spawning backdoor root shell...\n'
vm-test-run-ax25Simple> node2: connected to guest root shell
vm-test-run-ax25Simple> node2: (connecting took 6.00 seconds)
vm-test-run-ax25Simple> (finished: waiting for the VM to finish booting, in 6.00 seconds)
vm-test-run-ax25Simple> (finished: must succeed: lsmod | grep ax25, in 6.08 seconds)
vm-test-run-ax25Simple> node2: waiting for unit ax25-axports.target
vm-test-run-ax25Simple> (finished: waiting for unit ax25-axports.target, in 1.20 seconds)
vm-test-run-ax25Simple> node2: waiting for unit axlisten.service
vm-test-run-ax25Simple> (finished: waiting for unit axlisten.service, in 0.04 seconds)
vm-test-run-ax25Simple> node2: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured"
vm-test-run-ax25Simple> (finished: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured", in 0.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: lsmod | grep ax25
vm-test-run-ax25Simple> node3: waiting for the VM to finish booting
vm-test-run-ax25Simple> node3: Guest shell says: b'Spawning backdoor root shell...\n'
vm-test-run-ax25Simple> node3: connected to guest root shell
vm-test-run-ax25Simple> node3: (connecting took 0.00 seconds)
vm-test-run-ax25Simple> (finished: waiting for the VM to finish booting, in 0.00 seconds)
vm-test-run-ax25Simple> (finished: must succeed: lsmod | grep ax25, in 0.02 seconds)
vm-test-run-ax25Simple> node3: waiting for unit ax25-axports.target
vm-test-run-ax25Simple> (finished: waiting for unit ax25-axports.target, in 0.06 seconds)
vm-test-run-ax25Simple> node3: waiting for unit axlisten.service
vm-test-run-ax25Simple> (finished: waiting for unit axlisten.service, in 0.04 seconds)
vm-test-run-ax25Simple> node3: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured"
vm-test-run-ax25Simple> (finished: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured", in 0.02 seconds)
vm-test-run-ax25Simple> node1: must succeed: echo hello | ax25_call tnc0 NOCALL-1 NOCALL-2
vm-test-run-ax25Simple> (finished: waiting for unit ax25-axports.target, in 1.20 seconds)
vm-test-run-ax25Simple> node2: waiting for unit axlisten.service
vm-test-run-ax25Simple> (finished: waiting for unit axlisten.service, in 0.04 seconds)
vm-test-run-ax25Simple> node2: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured"
vm-test-run-ax25Simple> (finished: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured", in 0.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: lsmod | grep ax25
vm-test-run-ax25Simple> node3: waiting for the VM to finish booting
vm-test-run-ax25Simple> node3: Guest shell says: b'Spawning backdoor root shell...\n'
vm-test-run-ax25Simple> node3: connected to guest root shell
vm-test-run-ax25Simple> node3: (connecting took 0.00 seconds)
vm-test-run-ax25Simple> (finished: waiting for the VM to finish booting, in 0.00 seconds)
vm-test-run-ax25Simple> (finished: must succeed: lsmod | grep ax25, in 0.02 seconds)
vm-test-run-ax25Simple> node3: waiting for unit ax25-axports.target
vm-test-run-ax25Simple> (finished: waiting for unit ax25-axports.target, in 0.06 seconds)
vm-test-run-ax25Simple> node3: waiting for unit axlisten.service
vm-test-run-ax25Simple> (finished: waiting for unit axlisten.service, in 0.04 seconds)
vm-test-run-ax25Simple> node3: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured"
vm-test-run-ax25Simple> (finished: must fail: journalctl -o cat -u axlisten.service | grep -i "no AX.25 port data configured", in 0.02 seconds)
vm-test-run-ax25Simple> node1: must succeed: echo hello | ax25_call tnc0 NOCALL-1 NOCALL-2
vm-test-run-ax25Simple> (finished: must succeed: echo hello | ax25_call tnc0 NOCALL-1 NOCALL-2, in 0.03 seconds)
vm-test-run-ax25Simple> node2: must succeed: sleep 1
vm-test-run-ax25Simple> (finished: must succeed: sleep 1, in 1.02 seconds)
vm-test-run-ax25Simple> node2: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-1 to NOCALL-2 ctl I00" | grep hello
vm-test-run-ax25Simple> (finished: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-1 to NOCALL-2 ctl I00" | grep hello, in 0.02 seconds)
vm-test-run-ax25Simple> node1: must succeed: echo hello | ax25_call tnc0 NOCALL-1 NOCALL-3
vm-test-run-ax25Simple> (finished: must succeed: echo hello | ax25_call tnc0 NOCALL-1 NOCALL-3, in 0.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: sleep 1
vm-test-run-ax25Simple> (finished: must succeed: sleep 1, in 1.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-1 to NOCALL-3 ctl I00" | grep hello
vm-test-run-ax25Simple> (finished: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-1 to NOCALL-3 ctl I00" | grep hello, in 0.03 seconds)
vm-test-run-ax25Simple> node2: must succeed: sleep 5
vm-test-run-ax25Simple> (finished: must succeed: sleep 5, in 5.02 seconds)
vm-test-run-ax25Simple> node2: must succeed: echo hello | ax25_call tnc0 NOCALL-2 NOCALL-1
vm-test-run-ax25Simple> (finished: must succeed: echo hello | ax25_call tnc0 NOCALL-2 NOCALL-1, in 0.02 seconds)
vm-test-run-ax25Simple> node1: must succeed: sleep 1
vm-test-run-ax25Simple> (finished: must succeed: sleep 1, in 1.02 seconds)
vm-test-run-ax25Simple> node1: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-2 to NOCALL-1 ctl I00" | grep hello
vm-test-run-ax25Simple> (finished: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-2 to NOCALL-1 ctl I00" | grep hello, in 0.03 seconds)
vm-test-run-ax25Simple> node2: must succeed: echo hello | ax25_call tnc0 NOCALL-2 NOCALL-3
vm-test-run-ax25Simple> (finished: must succeed: echo hello | ax25_call tnc0 NOCALL-2 NOCALL-3, in 0.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: sleep 1
vm-test-run-ax25Simple> (finished: must succeed: sleep 1, in 1.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-2 to NOCALL-3 ctl I00" | grep hello
vm-test-run-ax25Simple> (finished: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-2 to NOCALL-3 ctl I00" | grep hello, in 0.03 seconds)
vm-test-run-ax25Simple> node3: must succeed: sleep 5
vm-test-run-ax25Simple> (finished: must succeed: sleep 5, in 5.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: echo hello | ax25_call tnc0 NOCALL-3 NOCALL-1
vm-test-run-ax25Simple> (finished: must succeed: echo hello | ax25_call tnc0 NOCALL-3 NOCALL-1, in 0.02 seconds)
vm-test-run-ax25Simple> node1: must succeed: sleep 1
vm-test-run-ax25Simple> (finished: must succeed: sleep 1, in 1.02 seconds)
vm-test-run-ax25Simple> node1: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-3 to NOCALL-1 ctl I00" | grep hello
vm-test-run-ax25Simple> (finished: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-3 to NOCALL-1 ctl I00" | grep hello, in 0.02 seconds)
vm-test-run-ax25Simple> node3: must succeed: echo hello | ax25_call tnc0 NOCALL-3 NOCALL-2
vm-test-run-ax25Simple> (finished: must succeed: echo hello | ax25_call tnc0 NOCALL-3 NOCALL-2, in 0.02 seconds)
vm-test-run-ax25Simple> node2: must succeed: sleep 1
vm-test-run-ax25Simple> (finished: must succeed: sleep 1, in 1.02 seconds)
vm-test-run-ax25Simple> node2: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-3 to NOCALL-2 ctl I00" | grep hello
vm-test-run-ax25Simple> (finished: must succeed: journalctl -o cat -u axlisten.service | grep -A1 "NOCALL-3 to NOCALL-2 ctl I00" | grep hello, in 0.02 seconds)
vm-test-run-ax25Simple> (finished: run the VM test script, in 32.25 seconds)
vm-test-run-ax25Simple> test script finished in 32.36s
vm-test-run-ax25Simple> cleanup
vm-test-run-ax25Simple> kill machine (pid 11)
vm-test-run-ax25Simple> qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12)
vm-test-run-ax25Simple> kill machine (pid 46)
vm-test-run-ax25Simple> qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12)
vm-test-run-ax25Simple> kill machine (pid 68)
vm-test-run-ax25Simple> qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/python3.12)
vm-test-run-ax25Simple> kill vlan (pid 9)
vm-test-run-ax25Simple> (finished: cleanup, in 0.01 seconds)
```
