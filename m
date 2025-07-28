From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] apache-airflow: 2.7.3 -> 2.10.5
Date: Mon, 28 Jul 2025 14:54:37 +0000
Message-ID: <396544.c3127612749@nixpkgs.nixlore.dev>
In-Reply-To: <396544@nixpkgs.nixlore.dev>
References: <396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396544#issuecomment-3127612749
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 396544`
Commit: `f09e0a9d294bdc8f60344e60d26cf5d3c945d472`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- apache-airflow
- apache-airflow.dist

I got an error in a few packages but this is one I can see from the logs
```
============================= test session starts ==============================
platform linux -- Python 3.13.5, pytest-8.3.5, pluggy-1.5.0
rootdir: /nix/store/m1vf08m1aaaapmb0yccgi0kqrv9gnwdd-python3.13-psutil-7.0.0/lib/python3.13/site-packages/psutil/tests
collecting ... ^Mcollected 47 items / 16 deselected / 31 selected                               

../../nix/store/m1vf08m1aaaapmb0yccgi0kqrv9gnwdd-python3.13-psutil-7.0.0/lib/python3.13/site-packages/psutil/tests/test_system.py . [  3%]
....................F.s.......                                           [100%]

=================================== FAILURES ===================================
_________________________ TestDiskAPIs.test_disk_usage _________________________

self = <psutil.tests.test_system.TestDiskAPIs testMethod=test_disk_usage>

    @pytest.mark.skipif(
        PYPY and not IS_64BIT, reason="unreliable on PYPY32 + 32BIT"
    )
    def test_disk_usage(self):
        usage = psutil.disk_usage(os.getcwd())
        assert usage._fields == ('total', 'used', 'free', 'percent')
    
        assert usage.total > 0, usage
        assert usage.used > 0, usage
        assert usage.free > 0, usage
        assert usage.total > usage.used, usage
        assert usage.total > usage.free, usage
        assert 0 <= usage.percent <= 100, usage.percent
        if hasattr(shutil, 'disk_usage'):
            # py >= 3.3, see: http://bugs.python.org/issue12442
            shutil_usage = shutil.disk_usage(os.getcwd())
            tolerance = 5 * 1024 * 1024  # 5MB
>           assert usage.total == shutil_usage.total
E           assert 1746690506752 == 1746690375680
E            +  where 1746690506752 = sdiskusage(total=1746690506752, used=13469614080, free=1733220892672, percent=0.8).total
E            +  and   1746690375680 = usage(total=1746690375680, used=13469483008, free=1733220892672).total

/nix/store/m1vf08m1aaaapmb0yccgi0kqrv9gnwdd-python3.13-psutil-7.0.0/lib/python3.13/site-packages/psutil/tests/test_system.py:639: AssertionError
=========================== short test summary info ============================
FAILED ../../nix/store/m1vf08m1aaaapmb0yccgi0kqrv9gnwdd-python3.13-psutil-7.0.0/lib/python3.13/site-packages/psutil/tests/test_system.py::TestDiskAPIs::test_disk_usage - assert 1746690506752 == 1746690375680
============ 1 failed, 29 passed, 1 skipped, 16 deselected in 0.94s ============
```
Here is some more of the output I see
```
error: Cannot build '/nix/store/kwmykhbsw8fws30d053fn6737zm9rg8j-python3.13-limits-5.4.0.drv'.
       Reason: 7 dependencies failed.
       Output paths:
         /nix/store/4aksf18ng1zj762s88rljsw70qs4dijb-python3.13-limits-5.4.0
         /nix/store/afg815yywdz2y5l9hx5mxkh6vh12azgd-python3.13-limits-5.4.0-dist
error: Cannot build '/nix/store/f15487bvnbnh7hhxsnk546w8p8dgbj5j-python3.13-flask-limiter-3.12.drv'.
       Reason: 4 dependencies failed.
       Output paths:
         /nix/store/0gcpr1jkpxl7shynh63b5ridksybq128-python3.13-flask-limiter-3.12
         /nix/store/awii1k5wd4my10yggnwd0hi2gh5wrwmh-python3.13-flask-limiter-3.12-dist
error: Cannot build '/nix/store/1h7sx8r61nq39la5kzdl3wpc2mqarsl0-python3.13-flask-appbuilder-4.6.1.drv'.
       Reason: 12 dependencies failed.
       Output paths:
         /nix/store/ps15k388sgm9sq52ry4wpdhw34jk5fj0-python3.13-flask-appbuilder-4.6.1-dist
         /nix/store/xf0dg5ljm2r2ykvygfv5q2ryx0m0924q-python3.13-flask-appbuilder-4.6.1
error: Cannot build '/nix/store/djdl7g5aagqa0lz33d4qnld16a5rrw4q-python3.13-apache-airflow-providers-fab-unstable.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/j6pmznv5jyjamp0dzqzzx5j5ysbayc71-python3.13-apache-airflow-providers-fab-unstable
error: Cannot build '/nix/store/9sglfjmns0dp4p5fi1vfcykm5014vk80-python3.13-apache-airflow-2.10.5.drv'.
       Reason: 16 dependencies failed.
       Output paths:
         /nix/store/b5mqsdaygkyx46ljm9hkp155rxr0pkcq-python3.13-apache-airflow-2.10.5-dist
         /nix/store/g2j60194jyidfny190s92cip7qz3b4w0-python3.13-apache-airflow-2.10.5
error: Cannot build '/nix/store/ldxsid0l0844d8y82m6s7zjvcscac22m-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/l5jrpwjwi9xnz3cadlzphbh8mhnkilws-review-shell
┏━ 168 Errors: 
 ⋮ 
┃        >
┃        >         assert usage.total > 0, usage
┃        >         assert usage.used > 0, usage
┃        >         assert usage.free > 0, usage
┃        >         assert usage.total > usage.used, usage
┃        >         assert usage.total > usage.free, usage
┃        >         assert 0 <= usage.percent <= 100, usage.percent
┃        >         if hasattr(shutil, 'disk_usage'):
┃        >             # py >= 3.3, see: http://bugs.python.org/issue12442
┃        >             shutil_usage = shutil.disk_usage(os.getcwd())
┃        >             tolerance = 5 * 1024 * 1024  # 5MB
┃        > >           assert usage.total == shutil_usage.total
┃        > E           assert 1746690506752 == 1746690375680
┃        > E            +  where 1746690506752 = sdiskusage(total=1746690506752, used=13469614080, free=1733220892672, percent=0.8).total
┃        > E            +  and   1746690375680 = usage(total=1746690375680, used=13469483008, free=1733220892672).total
┃        >
┃        > /nix/store/m1vf08m1aaaapmb0yccgi0kqrv9gnwdd-python3.13-psutil-7.0.0/lib/python3.13/site-packages/psutil/tests/test_system.py:639: AssertionError
┃        > =========================== short test summary info ============================
┃        > FAILED ../../nix/store/m1vf08m1aaaapmb0yccgi0kqrv9gnwdd-python3.13-psutil-7.0.0/lib/python3.13/site-packages/psutil/tests/test_system.py::TestDiskAPIs::test_disk_usage - assert 17…
┃        > ============ 1 failed, 29 passed, 1 skipped, 16 deselected in 0.94s ============
┃        For full logs, run:
┃          nix log /nix/store/8srynr7kdr4ywr6i0hdm94yhdxwdvpw4-python3.13-psutil-7.0.0.drv
┣━ Dependency Graph:
┃                                              ┌─ ⏸ python3.13-flask-2.2.5
┃                                           ┌─ ⏸ python3.13-flasgger-0.9.7.1
┃                                        ┌─ ⏸ python3.13-httpbin-0.10.2
┃                                     ┌─ ⏸ python3.13-pytest-httpbin-1.0.2
┃                                  ┌─ ⏸ python3.13-httpcore-1.0.9
┃                               ┌─ ⏸ python3.13-httpx-0.28.1
┃                            ┌─ ⏸ python3.13-proxy-py-2.4.9
┃                         ┌─ ⏸ python3.13-aiohttp-3.12.14
┃                      ┌─ ⏸ python3.13-elastic-transport-8.17.1
┃                   ┌─ ⏸ python3.13-elasticsearch-8.18.1
┃                ┌─ ⏸ python3.13-pytest-benchmark-5.1.0
┃             ┌─ ⏸ python3.13-limits-5.4.0
┃          ┌─ ⏸ python3.13-flask-limiter-3.12
┃       ┌─ ⏸ python3.13-flask-appbuilder-4.6.1
┃    ┌─ ⏸ python3.13-apache-airflow-providers-fab-unstable
┃ ┌─ ⏸ python3.13-apache-airflow-2.10.5
┃ ⏸ review-shell
┣━━━ Builds              │ Downloads         │ Host                                                             
┃        │ ✔ 384 │       │     │       │     │ localhost                                                        
┃        │       │       │     │ ↓ 957 │     │ https://cache.nixos.org                                          
┗━ ∑ ⏵ 0 │ ✔ 384 │ ⏸ 167 │ ↓ 0 │ ↓ 957 │ ⏸ 0 │ ⚠ Exited with 168 errors reported by nix at 10:48:04 after 10m47s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/396544
--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
apache-airflow apache-airflow.dist
```
