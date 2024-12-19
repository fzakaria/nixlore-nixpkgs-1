From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: esphome
Date: Thu, 19 Dec 2024 21:16:19 +0000
Message-ID: <366635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366635
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/d3c42f187194c26d9f0309a8ecc469d6c878ce33.tar.gz -p esphome`

## Build log

Build Log
```
<snip>
============================= test session starts ==============================
platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
testpaths: tests
plugins: hypothesis-6.112.2, asyncio-0.23.8, cov-nixpkgs-stub-1.0.0, mock-3.14.0
asyncio: mode=Mode.STRICT
collected 481 items                                                            

tests/component_tests/binary_sensor/test_binary_sensor.py ...            [  0%]
tests/component_tests/button/test_button.py ...                          [  1%]
tests/component_tests/deep_sleep/test_deep_sleep.py ....                 [  2%]
tests/component_tests/packages/test_packages.py ..............           [  4%]
tests/component_tests/sensor/test_sensor.py .                            [  5%]
tests/component_tests/text/test_text.py .....                            [  6%]
tests/component_tests/text_sensor/test_text_sensor.py ....               [  7%]
tests/dashboard/test_web_server.py .F                                    [  7%]
tests/dashboard/util/test_file.py ....                                   [  8%]
tests/unit_tests/test_codegen.py ....................................... [ 16%]
......................                                                   [ 20%]
tests/unit_tests/test_config_validation.py ............................. [ 27%]
.........................                                                [ 32%]
tests/unit_tests/test_core.py .......................................... [ 40%]
........................................................................ [ 55%]
.............................................................            [ 68%]
tests/unit_tests/test_cpp_generator.py ................................. [ 75%]
............................                                             [ 81%]
tests/unit_tests/test_cpp_helpers.py ....                                [ 82%]
tests/unit_tests/test_helpers.py ....................................... [ 90%]
.....................                                                    [ 94%]
tests/unit_tests/test_wizard.py ......................                   [ 99%]
tests/unit_tests/test_yaml_util.py ....                                  [100%]

=================================== FAILURES ===================================
______________________________ test_devices_page _______________________________

dashboard = <dashboard.test_web_server.DashboardTestHelper object at 0x7ffff46b6d20>

    @pytest.mark.asyncio
    async def test_devices_page(dashboard: DashboardTestHelper) -> None:
        response = await dashboard.fetch("/devices")
        assert response.code == 200
        assert response.headers["content-type"] == "application/json"
        json_data = json.loads(response.body.decode())
        configured_devices = json_data["configured"]
>       first_device = configured_devices[0]
E       IndexError: list index out of range

tests/dashboard/test_web_server.py:78: IndexError
---------------------------- Captured log teardown -----------------------------
ERROR    asyncio:base_events.py:1820 Task was destroyed but it is pending!
task: <Task pending name='Task-18' coro=<AsyncEngine._async_setup() running at /nix/store/6gjjymnl5v496a6i9s4iay3d7qbb1p50-python3.12-zeroconf-0.136.0/lib/python3.12/site-packages/zeroconf/_engine.py:88> wait_f
or=<Future finished result=None>>
ERROR    asyncio:base_events.py:1820 Task was destroyed but it is pending!
task: <Task cancelling name='Task-12' coro=<ESPHomeDashboard.async_run() running at /build/source/esphome/dashboard/core.py:168>>
=============================== warnings summary ===============================
tests/dashboard/test_web_server.py::test_devices_page
  /nix/store/ziygfgrrfki93xcr567isy6j2431qp7i-python3.12-pytest-8.3.3/lib/python3.12/site-packages/_pytest/unraisableexception.py:85: PytestUnraisableExceptionWarning: Exception ignored in: <coroutine object As
yncEngine._async_setup at 0x7ffff49f3b90>
  
  Traceback (most recent call last):
    File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 1439, in create_datagram_endpoint
      await waiter
  GeneratorExit
  
  During handling of the above exception, another exception occurred:
  
  Traceback (most recent call last):
    File "/nix/store/6gjjymnl5v496a6i9s4iay3d7qbb1p50-python3.12-zeroconf-0.136.0/lib/python3.12/site-packages/zeroconf/_engine.py", line 88, in _async_setup
      await self._async_create_endpoints()
    File "/nix/store/6gjjymnl5v496a6i9s4iay3d7qbb1p50-python3.12-zeroconf-0.136.0/lib/python3.12/site-packages/zeroconf/_engine.py", line 108, in _async_create_endpoints
      transport, protocol = await loop.create_datagram_endpoint(  # type: ignore[type-var]
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 1441, in create_datagram_endpoint
      transport.close()
    File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/selector_events.py", line 875, in close
      self._loop.call_soon(self._call_connection_lost, None)
    File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 795, in call_soon
      self._check_closed()
    File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 541, in _check_closed
      raise RuntimeError('Event loop is closed')
  RuntimeError: Event loop is closed
  
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/dashboard/test_web_server.py::test_devices_page - IndexError: list index out of range
=================== 1 failed, 480 passed, 1 warning in 5.73s ===================
error: builder for '/nix/store/cz43fqx4f0q9rahx9gfsazba2jx3yaz0-esphome-2024.11.3.drv' failed with exit code 1;
       last 25 log lines:
       >
       >   During handling of the above exception, another exception occurred:
       >
       >   Traceback (most recent call last):
       >     File "/nix/store/6gjjymnl5v496a6i9s4iay3d7qbb1p50-python3.12-zeroconf-0.136.0/lib/python3.12/site-packages/zeroconf/_engine.py", line 88, in _async_setup
       >       await self._async_create_endpoints()
       >     File "/nix/store/6gjjymnl5v496a6i9s4iay3d7qbb1p50-python3.12-zeroconf-0.136.0/lib/python3.12/site-packages/zeroconf/_engine.py", line 108, in _async_create_endpoints
       >       transport, protocol = await loop.create_datagram_endpoint(  # type: ignore[type-var]
       >                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 1441, in create_datagram_endpoint
       >       transport.close()
       >     File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/selector_events.py", line 875, in close
       >       self._loop.call_soon(self._call_connection_lost, None)
       >     File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 795, in call_soon
       >       self._check_closed()
       >     File "/nix/store/zv1kaq7f1q20x62kbjv6pfjygw5jmwl6-python3-3.12.7/lib/python3.12/asyncio/base_events.py", line 541, in _check_closed
       >       raise RuntimeError('Event loop is closed')
       >   RuntimeError: Event loop is closed
       >
       >     warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/dashboard/test_web_server.py::test_devices_page - IndexError: list index out of range
       > =================== 1 failed, 480 passed, 1 warning in 5.73s ===================
       For full logs, run 'nix log /nix/store/cz43fqx4f0q9rahx9gfsazba2jx3yaz0-esphome-2024.11.3.drv'.
```
## Additional context

The failure occurs during test runs.

This is a follow-up to https://github.com/NixOS/nixpkgs/issues/365717 which was closed due to not being able to reproduce.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241217.948a31b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/run/current-system/nixpkgs`

## Notify maintainers

@globin @mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366635
