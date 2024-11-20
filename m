From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.billiard (test timeout)
Date: Wed, 20 Nov 2024 16:42:43 +0000
Message-ID: <357170.c2489081177@nixpkgs.nixlore.dev>
In-Reply-To: <357170@nixpkgs.nixlore.dev>
References: <357170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357170#issuecomment-2489081177
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same occurs on c3f9d32635e9a96570619922ed6e9cfa3417e668.
```
=================================== FAILURES ===================================
_______________ test_pool.test_on_ready_counter_is_synchronized ________________

self = <t.unit.test_pool.test_pool object at 0x7ffff5bfaa20>

    def test_on_ready_counter_is_synchronized(self):
        for ctx in ('spawn', 'fork', 'forkserver'):
            pool = billiard.pool.Pool(processes=1, context=get_context(ctx))
>           pool.apply_async(func, (1,)).get(1)

t/unit/test_pool.py:53:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <ApplyResult: 7 ack:False ready:False>, timeout = 1

    def get(self, timeout=None):
        self.wait(timeout)
        if not self.ready():
>           raise TimeoutError
E           multiprocessing.context.TimeoutError

billiard/pool.py:1785: TimeoutError
```
Then I did `for i in $(seq 1 32); do killall -s SIGSTOP -u nixbld$i; done` (pausing all other builds), and the tests finished successfully.
So it really does depend on the load of the build machine.
