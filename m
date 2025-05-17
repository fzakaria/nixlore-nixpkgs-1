From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxmoxer: fix failing tests
Date: Sat, 17 May 2025 07:46:46 +0000
Message-ID: <405671.c2888195856@nixpkgs.nixlore.dev>
In-Reply-To: <405671@nixpkgs.nixlore.dev>
References: <405671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405671#issuecomment-2888195856
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still unable to build using ` → 'github:NixOS/nixpkgs/b1bebd0fe266bbd1820019612ead889e96a8fa2d?narHash=sha256-MmJvj6mlWzeRwKGLcwmZpKaOPZ5nJb/6al5CXqJsgjo%3D' (2025-05-15)`:

`nix log /nix/store/g3sn0v6s82qnkglx0h628a6lyhrp4dyz-python3.12-proxmoxer-2.2.0-unstable-2025-02-18.drv`
```log
tests/test_command_base.py .....................                         [ 11%]
tests/test_core.py ......................................                [ 32%]
tests/test_https.py ................................................     [ 58%]
tests/test_https_helpers.py ..........                                   [ 64%]
tests/test_imports.py ............                                       [ 70%]
tests/test_local.py ....                                                 [ 73%]
tests/test_paramiko.py .......                                           [ 76%]
tests/tools/test_files.py ...............................                [ 93%]
tests/tools/test_tasks.py ...F.......                                    [100%]

=================================== FAILURES ===================================
_______________________ TestBlockingStatus.test_timeout ________________________

self = <tests.tools.test_tasks.TestBlockingStatus object at 0x7ffff54b9df0>
mocked_prox = ProxmoxAPI (https backend for https://1.2.3.4:1234/api2/json)
caplog = <_pytest.logging.LogCaptureFixture object at 0x7ffff4b90a10>

    def test_timeout(self, mocked_prox, caplog):
        caplog.set_level(logging.DEBUG, logger="proxmoxer.core")
    
        status = Tasks.blocking_status(
            mocked_prox,
            "UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running",
            timeout=0.025,
            polling_interval=0.01,
        )
    
        assert status is None
       assert caplog.record_tuples == [
            (
                "proxmoxer.core",
                20,
                "GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status",
            ),
            (
                "proxmoxer.core",
                10,
                'Status code: 200, output: b\'{"data": {"id": "110", "pid": 1044989, "node": "node1", "pstart": 284768076, "status": "running", "upid": "UPID:node1:000FF
1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running", "starttime": 1661825068, "user": "root@pam", "type": "vzdump"}}\'',
            ),
            (
                "proxmoxer.core",
                20,
                "GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status",
            ),
            (
                "proxmoxer.core",
                10,
                'Status code: 200, output: b\'{"data": {"id": "110", "pid": 1044989, "node": "node1", "pstart": 284768076, "status": "running", "upid": "UPID:node1:000FF
1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running", "starttime": 1661825068, "user": "root@pam", "type": "vzdump"}}\'',
            ),
            (
                "proxmoxer.core",
                20,
                "GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status",
            ),
            (
                "proxmoxer.core",
                10,
                'Status code: 200, output: b\'{"data": {"id": "110", "pid": 1044989, "node": "node1", "pstart": 284768076, "status": "running", "upid": "UPID:node1:000FF
1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running", "starttime": 1661825068, "user": "root@pam", "type": "vzdump"}}\'',
            ),
        ]
E       assert [('proxmoxer....p"}}\''), ...] == [('proxmoxer....vzdump"}}\'')]
E         
E         Left contains 2 more items, first extra item: ('proxmoxer.core', 20, 'GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status')
E         Use -v to get more diff

tests/tools/test_tasks.py:123: AssertionError
------------------------------ Captured log call -------------------------------
INFO     proxmoxer.core:core.py:127 GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status
DEBUG    proxmoxer.core:core.py:144 Status code: 200, output: b'{"data": {"id": "110", "pid": 1044989, "node": "node1", "pstart": 284768076, "status": "running", "upid": "UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running", "starttime": 1661825068, "user": "root@pam", "type": "vzdump"}}'
INFO     proxmoxer.core:core.py:127 GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status
DEBUG    proxmoxer.core:core.py:144 Status code: 200, output: b'{"data": {"id": "110", "pid": 1044989, "node": "node1", "pstart": 284768076, "status": "running", "upid": "UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running", "starttime": 1661825068, "user": "root@pam", "type": "vzdump"}}'
INFO     proxmoxer.core:core.py:127 GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status
DEBUG    proxmoxer.core:core.py:144 Status code: 200, output: b'{"data": {"id": "110", "pid": 1044989, "node": "node1", "pstart": 284768076, "status": "running", "upid": "UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running", "starttime": 1661825068, "user": "root@pam", "type": "vzdump"}}'
INFO     proxmoxer.core:core.py:127 GET https://1.2.3.4:1234/api2/json/nodes/node1/tasks/UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running/status
DEBUG    proxmoxer.core:core.py:144 Status code: 200, output: b'{"data": {"id": "110", "pid": 1044989, "node": "node1", "pstart": 284768076, "status": "running", "upid": "UPID:node1:000FF1FD:10F9374C:630D702C:vzdump:110:root@pam:keep-running", "starttime": 1661825068, "user": "root@pam", "type": "vzdump"}}'
=========================== short test summary info ============================
FAILED tests/tools/test_tasks.py::TestBlockingStatus::test_timeout - assert [('proxmoxer....p"}}\''), ...] == [('proxmoxer....vzdump"}}\'')]
================= 1 failed, 181 passed, 1 deselected in 9.91s ==================
```
