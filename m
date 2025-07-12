From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyngrok: 7.2.11 -> 7.2.12
Date: Sat, 12 Jul 2025 18:01:07 +0000
Message-ID: <424498.c3065916543@nixpkgs.nixlore.dev>
In-Reply-To: <424498@nixpkgs.nixlore.dev>
References: <424498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424498#issuecomment-3065916543
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#424498](https://github.com/NixOS/nixpkgs/pull/424498)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 424498 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16240701905

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- authentik
- home-assistant-component-tests.twilio
- python312Packages.kopf
- python312Packages.kopf.dist
- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- authentik

  :white_check_mark: 17 packages built:

- home-assistant-component-tests.twilio
- python312Packages.kopf
- python312Packages.kopf.dist
- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.kopf
- python313Packages.kopf.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.kopf
- python312Packages.kopf.dist
- python313Packages.kopf
- python313Packages.kopf.dist

  :white_check_mark: 12 packages built:

- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---

Error logs: `x86_64-darwin`

python312Packages.kopf
<pre>
    async def test_threadsafe_indeed_works(timer, awakener, threader, event_queue, event_queue_loop):

        def thread_fn():
            asyncio.run_coroutine_threadsafe(event_queue.put(object()), loop=event_queue_loop)

        awakener(0.7)
        threader(0.3, thread_fn)

        with timer:
            await event_queue.get()

>       assert 0.2 <= timer.seconds <= 0.4
E       assert 0.4268803749999961 <= 0.4
E        +  where 0.4268803749999961 = <Timer: 0.4268803749999961s (finished)>.seconds

tests/posting/test_threadsafety.py:115: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_threadsafe_indeed_works - assert 0.4268803749999961 <= 0.4
=========== 1 failed, 6784 passed, 147 skipped in 170.09s (0:02:50) ============</pre>

python313Packages.kopf
<pre>tests/timing/test_sleeping.py:11: AssertionError
_____________________ test_by_event_set_before_time_comes ______________________

timer = <Timer: 0.08224858300002325s (finished)>

    async def test_by_event_set_before_time_comes(timer):
        event = asyncio.Event()
        asyncio.get_running_loop().call_later(0.07, event.set)
        with timer:
            unslept = await sleep(0.10, event)
        assert unslept is not None
>       assert 0.02 <= unslept <= 0.04
E       assert 0.02 <= 0.017777459000035384

tests/timing/test_sleeping.py:58: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.4490558749999991 <= 0.4
FAILED tests/timing/test_sleeping.py::test_the_only_delay_is_awaited - assert 0.11290116699990449 < 0.11
FAILED tests/timing/test_sleeping.py::test_by_event_set_before_time_comes - assert 0.02 <= 0.017777459000035384
=========== 3 failed, 6782 passed, 147 skipped in 166.36s (0:02:46) ============</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.kopf
- python312Packages.kopf.dist
- python313Packages.kopf
- python313Packages.kopf.dist

  :white_check_mark: 12 packages built:

- python312Packages.meshcat
- python312Packages.meshcat.dist
- python312Packages.pyngrok
- python312Packages.pyngrok.dist
- python312Packages.twilio
- python312Packages.twilio.dist
- python313Packages.meshcat
- python313Packages.meshcat.dist
- python313Packages.pyngrok
- python313Packages.pyngrok.dist
- python313Packages.twilio
- python313Packages.twilio.dist

---

Error logs: `aarch64-darwin`

python312Packages.kopf
<pre>    async def test_queueing_is_threadsafe(timer, awakener, threader, event_queue, event_queue_loop,
                                          settings_via_contextvar):

        def thread_fn():
            event(OBJ1, type='type1', reason='reason1', message='message1')

        awakener(0.7)
        threader(0.3, thread_fn)

        with timer:
            await event_queue.get()

>       assert 0.2 <= timer.seconds <= 0.4
E       assert 0.41250379199999543 <= 0.4
E        +  where 0.41250379199999543 = <Timer: 0.41250379199999543s (finished)>.seconds

tests/posting/test_threadsafety.py:130: AssertionError
=========================== short test summary info ============================
FAILED tests/posting/test_threadsafety.py::test_queueing_is_threadsafe - assert 0.41250379199999543 <= 0.4
=========== 1 failed, 6784 passed, 147 skipped in 105.74s (0:01:45) ============</pre>

python313Packages.kopf
<pre>        e1 = RawEvent(type=etype, object=RawBody(metadata={'name': 'ns1'}))

        async def delayed_injection(delay: float):
            await asyncio.sleep(delay)
            await process_discovered_namespace_event(
                insights=insights, raw_event=e1, namespaces=['ns*'])

        task = asyncio.create_task(delayed_injection(0.1))
        with timer:
            async with insights.revised:
                await insights.revised.wait()
        await task
>       assert 0.1 < timer.seconds < 0.11
E       assert 0.11281816700000036 < 0.11
E        +  where 0.11281816700000036 = <Timer: 0.11281816700000036s (finished)>.seconds

tests/observation/test_processing_of_namespaces.py:42: AssertionError
=========================== short test summary info ============================
FAILED tests/observation/test_processing_of_namespaces.py::test_followups_for_addition[ADDED] - assert 0.11281816700000036 < 0.11
=========== 1 failed, 6784 passed, 147 skipped in 105.09s (0:01:45) ============</pre>
