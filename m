From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gotosocial: fix failing tests
Date: Wed, 06 Nov 2024 14:25:27 +0000
Message-ID: <353901.c2459895433@nixpkgs.nixlore.dev>
In-Reply-To: <353901@nixpkgs.nixlore.dev>
References: <353901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353901#issuecomment-2459895433
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine: must succeed: gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm
machine # [   20.193464] systemd[1]: Starting /nix/store/dyjgsbnq4f2myp2y4s7c237pzjnfsbz7-gotosocial-0.17.3/bin/gotosocial --config-path /nix/store/q4a9c42395xgpxfsn0436jlppvfnwmkx-config.yml admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm...
machine # [   20.217102] systemd[1]: Started /nix/store/dyjgsbnq4f2myp2y4s7c237pzjnfsbz7-gotosocial-0.17.3/bin/gotosocial --config-path /nix/store/q4a9c42395xgpxfsn0436jlppvfnwmkx-config.yml admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm.
machine # [   20.370245] systemd[1]: gotosocial-admin.service: Deactivated successfully.
(finished: must succeed: gotosocial-admin account create --username nickname --email email@example.com --password kurtz575VPeBgjVm, in 0.21 seconds)
machine: must succeed: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$'
machine # [   20.414494] gotosocial[892]: timestamp="06/11/2024 14:24:39.338" func=server.init.func1.Logger.13.1 level=INFO latency="3.703543ms" userAgent=curl/8.10.1 method=GET statusCode=200 path=/nodeinfo/2.0 clientIP=127.0.0.1 requestID=mvwxr0ck04000y48nwxg msg="OK: wrote 222B"
(finished: must succeed: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$', in 0.04 seconds)
(finished: run the VM test script, in 20.87 seconds)
test script finished in 20.91s
cleanup
kill machine (pid 1380465)
qemu-kvm: terminating on signal 15 from pid 1363734 (/nix/store/901c80rlps5q05bnjk1sj4zaz5k736nc-python3-3.12.7/bin/python3.12)
kill vlan (pid 1380463)
(finished: cleanup, in 0.01 seconds)
```
