From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.locust: init at 2.31.2
Date: Thu, 05 Sep 2024 09:23:09 +0000
Message-ID: <334644.c2331031933@nixpkgs.nixlore.dev>
In-Reply-To: <334644@nixpkgs.nixlore.dev>
References: <334644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334644#issuecomment-2331031933
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests still fail for me:
```
locust/test/test_wait_time.py ..F                                        [100%]

=================================== FAILURES ===================================
_____________________ TestWaitTime.test_default_wait_time ______________________

self = <locust.test.test_wait_time.TestWaitTime testMethod=test_default_wait_time>

    def test_default_wait_time(self):
        class MyUser(User):
            pass  # default is wait_time = constant(0)
    
        class TaskSet1(TaskSet):
            pass
    
        self.assertEqual(0, MyUser(self.environment).wait_time())
        self.assertEqual(0, TaskSet1(MyUser(self.environment)).wait_time())
        taskset = TaskSet1(MyUser(self.environment))
        start_time = time.perf_counter()
        taskset.wait()
>       self.assertLess(time.perf_counter() - start_time, 0.002)
E       AssertionError: 0.003107277094386518 not less than 0.002

locust/test/test_wait_time.py:58: AssertionError
```
