From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.sentry-sdk: 1.45.1 -> 2.25.0
Date: Tue, 22 Apr 2025 14:37:55 +0000
Message-ID: <400392.c2821554126@nixpkgs.nixlore.dev>
In-Reply-To: <400392@nixpkgs.nixlore.dev>
References: <400392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400392#issuecomment-2821554126
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update caused a regression for `aarch64-darwin`:
```
============================= test session starts ==============================
platform darwin -- Python 3.12.9, pytest-8.3.5, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.12-sentry-sdk-2.25.0.drv-1/source
configfile: pyproject.toml
plugins: asyncio-0.26.0, forked-1.6.0, localserver-0.9.0.post0, xdist-3.6.1
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
8 workers [2020 items]                                                 
s..s....s.........s..................s............s..................... [  3%]
..................................s.....s......s........................ [  7%]
..................ss............................................s....... [ 10%]
.....sss.......127.0.0.1 - - [22/Apr/2025 14:29:27] "GET /200 HTTP/1.1" 200 -
......................................................... [ 14%]
..............................s...................s..................... [ 17%]
.........s.............................................................. [ 21%]
..s..................................................................... [ 24%]
......s..s.........s......s.......................Fs...............Fs... [ 28%]
.............................s..........s......s...s........s....s...s.. [ 32%]
.s...s...s....s.s..s...s...s...s..s....s.s...s.s.ss.ss.sssssssss.ss.ss.s [ 35%]
.sss.ssssss.sssss.sssss..sssss..sssss.sssss.ssssss..sssss.sssss.sssss.ss [ 39%]
sss.sss.sss.sssss.sss.ss.sssssssss.s.ssssssssssss.ssss.s.ssss.s.ssss.sss [ 42%]
ss..ssss.ss.sssss.s.sssss.sss.ss.sssss.sss.sss.ssssss.ss.sss.sss.s.s.s.s [ 46%]
..ss.s.s.s.s.s.s.s.s.s.s..s...ss.s..s.s.s.s.s..s..s.s.s.s.s.s.s.s.sss.ss [ 49%]
ssssssssssssssssss.sss.ssssssssssssssssssss.ssssssssssssssssssss.sssssss [ 53%]
sssssssssssss.ssssss.ssssssssssssss.sssssssssss.ssssssssss.ssssssssss.ss [ 57%]
ssssssss.s.ss.ssssssss.ssssssssssss.ssssssss............................ [ 60%]
.............s..s.s..s..s.s.s.sssss.ssss.s.s.s..s..ss...s.s.s.s.s....... [ 64%]
........................................................................ [ 67%]
........................................................................ [ 71%]
.s....s..s..s..s..s.s..s..s..s..s..s..s..s..s..s..s..................... [ 74%]
........................................................................ [ 78%]
......................................................s.s......s........ [ 81%]
................s....................................................... [ 85%]
........................................................................ [ 89%]
........................................................................ [ 92%]
........................................................................ [ 96%]
........................................................................ [ 99%]
....                                                                     [100%]
=================================== FAILURES ===================================
_ test_continuous_profiler_auto_start_and_stop_sampled[non-experiment-thread] __
[gw4] darwin -- Python 3.12.9 /nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12
sentry_init = <function sentry_init.<locals>.inner at 0x10553d1c0>
capture_envelopes = <function capture_envelopes.<locals>.inner at 0x10510b060>
mode = 'thread'
make_options = <function get_client_options.<locals>.client_options at 0x104e20400>
teardown_profiling = None

    @pytest.mark.parametrize(
        "mode",
        [
            pytest.param("thread"),
            pytest.param("gevent", marks=requires_gevent),
        ],
    )
    @pytest.mark.parametrize(
        "make_options",
        [
            pytest.param(get_client_options(True), id="non-experiment"),
            pytest.param(get_client_options(False), id="experiment"),
        ],
    )
    @mock.patch("sentry_sdk.profiler.continuous_profiler.DEFAULT_SAMPLING_FREQUENCY", 21)
    def test_continuous_profiler_auto_start_and_stop_sampled(
        sentry_init,
        capture_envelopes,
        mode,
        make_options,
        teardown_profiling,
    ):
        options = make_options(
            mode=mode, profile_session_sample_rate=1.0, lifecycle="trace"
        )
        sentry_init(
            traces_sample_rate=1.0,
            **options,
        )
    
        envelopes = capture_envelopes()
    
        thread = threading.current_thread()
    
        for _ in range(3):
            envelopes.clear()
    
            with sentry_sdk.start_transaction(name="profiling 1"):
                assert get_profiler_id() is not None, "profiler should be running"
                with sentry_sdk.start_span(op="op"):
                    time.sleep(0.1)
                assert get_profiler_id() is not None, "profiler should be running"
    
            # the profiler takes a while to stop in auto mode so if we start
            # a transaction immediately, it'll be part of the same chunk
            assert get_profiler_id() is not None, "profiler should be running"
    
            with sentry_sdk.start_transaction(name="profiling 2"):
                assert get_profiler_id() is not None, "profiler should be running"
                with sentry_sdk.start_span(op="op"):
                    time.sleep(0.1)
                assert get_profiler_id() is not None, "profiler should be running"
    
            # wait at least 1 cycle for the profiler to stop
            time.sleep(0.2)
>           assert get_profiler_id() is None, "profiler should not be running"
E           AssertionError: profiler should not be running
E           assert '54d2389770634572a99db1bdebcee9a8' is None
E            +  where '54d2389770634572a99db1bdebcee9a8' = get_profiler_id()

tests/profiler/test_continuous_profiler.py:483: AssertionError
___ test_continuous_profiler_auto_start_and_stop_sampled[experiment-thread] ____
[gw4] darwin -- Python 3.12.9 /nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12
sentry_init = <function sentry_init.<locals>.inner at 0x10510b420>
capture_envelopes = <function capture_envelopes.<locals>.inner at 0x10510b4c0>
mode = 'thread'
make_options = <function get_client_options.<locals>.client_options at 0x104e204a0>
teardown_profiling = None

    @pytest.mark.parametrize(
        "mode",
        [
            pytest.param("thread"),
            pytest.param("gevent", marks=requires_gevent),
        ],
    )
    @pytest.mark.parametrize(
        "make_options",
        [
            pytest.param(get_client_options(True), id="non-experiment"),
            pytest.param(get_client_options(False), id="experiment"),
        ],
    )
    @mock.patch("sentry_sdk.profiler.continuous_profiler.DEFAULT_SAMPLING_FREQUENCY", 21)
    def test_continuous_profiler_auto_start_and_stop_sampled(
        sentry_init,
        capture_envelopes,
        mode,
        make_options,
        teardown_profiling,
    ):
        options = make_options(
            mode=mode, profile_session_sample_rate=1.0, lifecycle="trace"
        )
        sentry_init(
            traces_sample_rate=1.0,
            **options,
        )
    
        envelopes = capture_envelopes()
    
        thread = threading.current_thread()
    
        for _ in range(3):
            envelopes.clear()
    
            with sentry_sdk.start_transaction(name="profiling 1"):
                assert get_profiler_id() is not None, "profiler should be running"
                with sentry_sdk.start_span(op="op"):
                    time.sleep(0.1)
                assert get_profiler_id() is not None, "profiler should be running"
    
            # the profiler takes a while to stop in auto mode so if we start
            # a transaction immediately, it'll be part of the same chunk
            assert get_profiler_id() is not None, "profiler should be running"
    
            with sentry_sdk.start_transaction(name="profiling 2"):
                assert get_profiler_id() is not None, "profiler should be running"
                with sentry_sdk.start_span(op="op"):
                    time.sleep(0.1)
                assert get_profiler_id() is not None, "profiler should be running"
    
            # wait at least 1 cycle for the profiler to stop
            time.sleep(0.2)
>           assert get_profiler_id() is None, "profiler should not be running"
E           AssertionError: profiler should not be running
E           assert '258bafe1332e4be0804f7e090d6862fc' is None
E            +  where '258bafe1332e4be0804f7e090d6862fc' = get_profiler_id()

tests/profiler/test_continuous_profiler.py:483: AssertionError
=============================== warnings summary ===============================
tests/conftest.py:615: 16 warnings
  /private/tmp/nix-build-python3.12-sentry-sdk-2.25.0.drv-1/source/tests/conftest.py:615: DeprecationWarning: setDaemon() is deprecated, set the daemon attribute instead
    mock_server_thread.setDaemon(True)

tests/test_client.py:1339
tests/test_client.py:1339
tests/test_client.py:1339
tests/test_client.py:1339
tests/test_client.py:1339
tests/test_client.py:1339
tests/test_client.py:1339
tests/test_client.py:1339
  /private/tmp/nix-build-python3.12-sentry-sdk-2.25.0.drv-1/source/tests/test_client.py:1339: PytestCollectionWarning: cannot collect test class 'TestSpanClientReports' because it has a __init__ constructor (from: tests/test_client.py)
    class TestSpanClientReports:

tests/profiler/test_transaction_profiler.py: 38 warnings
tests/test_ai_monitoring.py: 4 warnings
tests/test_api.py: 16 warnings
tests/test_basics.py: 5 warnings
tests/test_client.py: 47 warnings
tests/test_transport.py: 38 warnings
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35427) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/profiler/test_continuous_profiler.py: 20 warnings
tests/profiler/test_transaction_profiler.py: 43 warnings
tests/test_metrics.py: 30 warnings
tests/test_transport.py: 284 warnings
tests/utils/test_contextvars.py: 1 warning
tests/test_monitor.py: 5 warnings
tests/test_propagationcontext.py: 13 warnings
tests/test_scope.py: 9 warnings
tests/test_scrubber.py: 9 warnings
tests/test_tracing_utils.py: 11 warnings
tests/test_types.py: 2 warnings
tests/test_utils.py: 67 warnings
tests/tracing/test_misc.py: 14 warnings
tests/tracing/test_sample_rand.py: 11 warnings
tests/tracing/test_sampling.py: 11 warnings
tests/tracing/test_span_name.py: 2 warnings
tests/utils/test_general.py: 12 warnings
tests/utils/test_transaction.py: 1 warning
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35426) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/test_basics.py: 44 warnings
tests/test_client.py: 67 warnings
tests/test_transport.py: 36 warnings
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35431) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/integrations/logging/test_logging.py: 8 warnings
tests/integrations/modules/test_modules.py: 1 warning
tests/integrations/rust_tracing/test_rust_tracing.py: 16 warnings
tests/integrations/serverless/test_serverless.py: 2 warnings
tests/integrations/stdlib/test_httplib.py: 13 warnings
tests/integrations/stdlib/test_subprocess.py: 23 warnings
tests/test_client.py: 12 warnings
tests/test_conftest.py: 32 warnings
tests/test_transport.py: 107 warnings
tests/test_propagationcontext.py: 6 warnings
tests/test_scope.py: 32 warnings
tests/test_serializer.py: 14 warnings
tests/test_sessions.py: 4 warnings
tests/test_utils.py: 75 warnings
tests/tracing/test_baggage.py: 1 warning
tests/tracing/test_deprecated.py: 4 warnings
tests/tracing/test_http_headers.py: 4 warnings
tests/tracing/test_integration_tests.py: 8 warnings
tests/tracing/test_misc.py: 10 warnings
tests/tracing/test_noop_span.py: 3 warnings
tests/tracing/test_sample_rand.py: 13 warnings
tests/tracing/test_sample_rand_propagation.py: 2 warnings
tests/tracing/test_sampling.py: 10 warnings
tests/tracing/test_span_name.py: 2 warnings
tests/utils/test_general.py: 13 warnings
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35423) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/test_basics.py: 63 warnings
tests/test_conftest.py: 6 warnings
tests/test_crons.py: 17 warnings
tests/test_dsc.py: 7 warnings
tests/test_envelope.py: 9 warnings
tests/test_exceptiongroup.py: 4 warnings
tests/test_metrics.py: 14 warnings
tests/test_transport.py: 61 warnings
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35428) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/integrations/argv/test_argv.py: 1 warning
tests/integrations/asyncio/test_asyncio.py: 10 warnings
tests/integrations/cloud_resource_context/test_cloud_resource_context.py: 32 warnings
tests/integrations/excepthook/test_excepthook.py: 4 warnings
tests/integrations/logging/test_logging.py: 16 warnings
tests/test_client.py: 45 warnings
tests/test_transport.py: 34 warnings
tests/utils/test_contextvars.py: 1 warning
tests/test_metrics.py: 7 warnings
tests/test_sessions.py: 3 warnings
tests/test_spotlight.py: 4 warnings
tests/test_tracing_utils.py: 10 warnings
tests/tracing/test_integration_tests.py: 7 warnings
tests/tracing/test_misc.py: 4 warnings
tests/tracing/test_sample_rand.py: 5 warnings
tests/tracing/test_sampling.py: 11 warnings
tests/utils/test_general.py: 19 warnings
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35422) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/integrations/test_gnu_backtrace.py: 22 warnings
tests/integrations/threading/test_threading.py: 9 warnings
tests/integrations/wsgi/test_wsgi.py: 13 warnings
tests/new_scopes_compat/test_new_scopes_compat.py: 8 warnings
tests/new_scopes_compat/test_new_scopes_compat_event.py: 5 warnings
tests/profiler/test_continuous_profiler.py: 6 warnings
tests/test_exceptiongroup.py: 1 warning
tests/test_feature_flags.py: 5 warnings
tests/test_full_stack_frames.py: 4 warnings
tests/test_import.py: 1 warning
tests/test_logs.py: 9 warnings
tests/test_lru_cache.py: 9 warnings
tests/test_metrics.py: 28 warnings
tests/test_transport.py: 17 warnings
tests/utils/test_contextvars.py: 1 warning
tests/test_utils.py: 55 warnings
tests/tracing/test_baggage.py: 2 warnings
tests/tracing/test_decorator.py: 6 warnings
tests/tracing/test_deprecated.py: 1 warning
tests/tracing/test_http_headers.py: 2 warnings
tests/tracing/test_integration_tests.py: 6 warnings
tests/tracing/test_misc.py: 7 warnings
tests/tracing/test_noop_span.py: 1 warning
tests/tracing/test_propagation.py: 4 warnings
tests/tracing/test_sample_rand.py: 12 warnings
tests/tracing/test_sampling.py: 13 warnings
tests/utils/test_general.py: 20 warnings
tests/utils/test_transaction.py: 1 warning
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35425) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

tests/integrations/stdlib/test_subprocess.py: 4 warnings
tests/integrations/sys_exit/test_sys_exit.py: 13 warnings
tests/integrations/test_gnu_backtrace.py: 46 warnings
tests/test_transport.py: 40 warnings
  /nix/store/ygjpyfkwq61g230riga5j5hawaj3nl86-python3.12-py-1.11.0/lib/python3.12/site-packages/py/_process/forkedfunc.py:45: DeprecationWarning: This process (pid=35424) is multi-threaded, use of fork() may lead to deadlocks in the child.
    pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/profiler/test_continuous_profiler.py::test_continuous_profiler_auto_start_and_stop_sampled[non-experiment-thread]
FAILED tests/profiler/test_continuous_profiler.py::test_continuous_profiler_auto_start_and_stop_sampled[experiment-thread]
========= 2 failed, 1530 passed, 540 skipped, 2044 warnings in 43.23s ==========
```
