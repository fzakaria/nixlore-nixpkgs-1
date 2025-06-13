From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.12 -> 0.7.13
Date: Fri, 13 Jun 2025 14:18:56 +0000
Message-ID: <416444.c2970558892@nixpkgs.nixlore.dev>
In-Reply-To: <416444@nixpkgs.nixlore.dev>
References: <416444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416444#issuecomment-2970558892
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I have a `home-assistant` failure: `test_bootstrap_does_not_preimport_stage_1_integrations` timed out.
```
2025-06-13 14:16:12.734 INFO     MainThread asyncio:base_events.py:1792 execute program '/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/bin/python3.13': <_UnixSubprocessTransport pid=9049 running stdout=<_UnixReadPipeTransport fd=22 polling>>
--------------------------- Captured stderr teardown ---------------------------
INFO:asyncio:<_UnixReadPipeTransport fd=22 polling> was closed by peer
INFO:asyncio:<_UnixSubprocessTransport pid=9049 running stdout=<_UnixReadPipeTransport closed fd=22 closed>> exited with return code 0
---------------------------- Captured log teardown -----------------------------
2025-06-13 14:16:36.905 INFO     MainThread asyncio:unix_events.py:570 <_UnixReadPipeTransport fd=22 polling> was closed by peer
2025-06-13 14:16:36.975 INFO     MainThread asyncio:base_subprocess.py:229 <_UnixSubprocessTransport pid=9049 running stdout=<_UnixReadPipeTransport closed fd=22 closed>> exited with return code 0
=========================== short test summary info ============================
FAILED tests/test_bootstrap.py::test_bootstrap_does_not_preimport_stage_1_integrations - Failed: Timeout >20.0s
============ 1 failed, 6010 passed, 2 skipped in 225.63s (0:03:45) =============
```
Edit: passed the second time, might be flaky
