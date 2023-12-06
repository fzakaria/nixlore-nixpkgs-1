From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: eventlet
Date: Wed, 06 Dec 2023 08:34:31 +0000
Message-ID: <272430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272430
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `eventlet`

I used `python311Full` with `enableOptimizations = true;`.

### Build log
Build log
```
============================= test session starts ==============================
platform linux -- Python 3.11.6, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/source
collected 705 items / 18 deselected / 687 selected

tests/api_test.py .........                                              [  1%]
tests/backdoor_test.py ..s.                                              [  1%]
tests/convenience_test.py ...........                                    [  3%]
tests/dagpool_test.py ......................                             [  6%]
tests/db_pool_test.py .....sssssssssssssssssssssssssssssssssssssssssssss [ 13%]
sssssssssssssssssssssssssssssssssss                                      [ 19%]
tests/debug_test.py .........                                            [ 20%]
tests/env_test.py .....                                                  [ 21%]
tests/event_test.py .......                                              [ 22%]
tests/green_http_test.py ...                                             [ 22%]
tests/green_profile_test.py .                                            [ 22%]
tests/green_select_test.py .                                             [ 22%]
tests/greendns_test.py ................................................. [ 29%]
..............................                                           [ 34%]
tests/greenio_test.py ...s......FEFFFF.................................. [ 41%]
.                                                                        [ 41%]
tests/greenpool_test.py ............................                     [ 45%]
tests/greenthread_test.py .......................                        [ 49%]
tests/hub_test.py .............s........                                 [ 52%]
tests/mysqldb_test.py sssssssss                                          [ 53%]
tests/openssl_test.py s                                                  [ 53%]
tests/os_test.py .                                                       [ 53%]
tests/patcher_psycopg_test.py s                                          [ 54%]
tests/patcher_test.py .................................s..........       [ 60%]
tests/pools_test.py .............                                        [ 62%]
tests/queue_test.py .........................                            [ 65%]
tests/semaphore_test.py .......                                          [ 66%]
tests/socket_test.py .......                                             [ 67%]
tests/ssl_test.py ...............                                        [ 70%]
tests/subprocess_test.py .......                                         [ 71%]
tests/test__event.py ..                                                  [ 71%]
tests/test__greenness.py .                                               [ 71%]
tests/test__refcount.py ..                                               [ 71%]
tests/test__socket_errors.py ....                                        [ 72%]
tests/thread_test.py ......                                              [ 73%]
tests/timeout_test.py ......                                             [ 74%]
tests/timer_test.py ..                                                   [ 74%]
tests/tpool_test.py ..............................                       [ 78%]
tests/websocket_new_test.py .....................                        [ 81%]
tests/websocket_test.py ........................                         [ 85%]
tests/wsgi_test.py ...................................................s. [ 93%]
.......................                                                  [ 96%]
tests/zmq_test.py ssssssssssssssssssssssss                               [100%]

==================================== ERRORS ====================================
____________ ERROR at teardown of TestGreenSocket.test_full_duplex _____________
tests/__init__.py:208: in tearDown
    verify_hub_empty()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def verify_hub_empty():

        def format_listener(listener):
            return 'Listener %r for greenlet %r with run callback %r' % (
                listener, listener.greenlet, getattr(listener.greenlet, 'run', None))

        from eventlet import hubs
        hub = hubs.get_hub()
        readers = hub.get_readers()
        writers = hub.get_writers()
        num_readers = len(readers)
        num_writers = len(writers)
        num_timers = hub.get_timers_count()
>       assert num_readers == 0 and num_writers == 0, \
            "Readers: %s (%d) Writers: %s (%d)" % (
                ', '.join(map(format_listener, readers)), num_readers,
                ', '.join(map(format_listener, writers)), num_writers,
            )
E       AssertionError: Readers: Listener FdListener('read', 17, <built-in method switch of GreenThread object at 0x7ffff5539d40>, <built-in method throw of GreenThread object at 0x7ffff5539d40>) for greenlet <GreenThread object at 0x7ffff5539d40 (otid=0x7ffff627e220) suspended active started> with run callback None (1) Writers:  (0)

tests/__init__.py:260: AssertionError
=================================== FAILURES ===================================
_______________________ TestGreenSocket.test_full_duplex _______________________

self = <tests.greenio_test.TestGreenSocket testMethod=test_full_duplex>

    def test_full_duplex(self):
        large_data = b'*' * 10 * min_buf_size()
        listener = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        listener.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        listener.bind(('127.0.0.1', 0))
        listener.listen(50)
        bufsized(listener)

        def send_large(sock):
            sock.sendall(large_data)

        def read_large(sock):
            result = sock.recv(len(large_data))
            while len(result) < len(large_data):
                result += sock.recv(len(large_data))
            self.assertEqual(result, large_data)

        def server():
            (sock, addr) = listener.accept()
            sock = bufsized(sock)
            send_large_coro = eventlet.spawn(send_large, sock)
            eventlet.sleep(0)
            result = sock.recv(10)
            expected = b'hello world'
            while len(result) < len(expected):
                result += sock.recv(10)
            self.assertEqual(result, expected)
            send_large_coro.wait()

        server_evt = eventlet.spawn(server)
        client = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        client.connect(('127.0.0.1', listener.getsockname()[1]))
        bufsized(client)
        large_evt = eventlet.spawn(read_large, client)
        eventlet.sleep(0)
        client.sendall(b'hello world')
        server_evt.wait()
>       large_evt.wait()

tests/greenio_test.py:426:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
eventlet/greenthread.py:181: in wait
    return self._exit_event.wait()
eventlet/event.py:125: in wait
    result = hub.switch()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <eventlet.hubs.epolls.Hub object at 0x7ffff4da81d0>

    def switch(self):
        cur = greenlet.getcurrent()
        assert cur is not self.greenlet, 'Cannot switch to MAINLOOP from MAINLOOP'
        switch_out = getattr(cur, 'switch_out', None)
        if switch_out is not None:
            try:
                switch_out()
            except:
                self.squelch_generic_exception(sys.exc_info())
        self.ensure_greenlet()
        try:
            if self.greenlet.parent is not cur:
                cur.parent = self.greenlet
        except ValueError:
            pass  # gets raised if there is a greenlet parent cycle
        clear_sys_exc_info()
>       return self.greenlet.switch()
E       tests.TestIsTakingTooLong: 1

eventlet/hubs/hub.py:313: TestIsTakingTooLong
___________________ TestGreenSocket.test_invalid_connection ____________________
tests/__init__.py:208: in tearDown
    verify_hub_empty()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def verify_hub_empty():

        def format_listener(listener):
            return 'Listener %r for greenlet %r with run callback %r' % (
                listener, listener.greenlet, getattr(listener.greenlet, 'run', None))

        from eventlet import hubs
        hub = hubs.get_hub()
        readers = hub.get_readers()
        writers = hub.get_writers()
        num_readers = len(readers)
        num_writers = len(writers)
        num_timers = hub.get_timers_count()
>       assert num_readers == 0 and num_writers == 0, \
            "Readers: %s (%d) Writers: %s (%d)" % (
                ', '.join(map(format_listener, readers)), num_readers,
                ', '.join(map(format_listener, writers)), num_writers,
            )
E       AssertionError: Readers: Listener FdListener('read', 17, <built-in method switch of GreenThread object at 0x7ffff5539d40>, <built-in method throw of GreenThread object at 0x7ffff5539d40>) for greenlet <GreenThread object at 0x7ffff5539d40 (otid=0x7ffff627e220) suspended active started> with run callback None (1) Writers:  (0)

tests/__init__.py:260: AssertionError
___________ TestGreenSocket.test_nonblocking_accept_mark_as_reopened ___________
tests/__init__.py:208: in tearDown
    verify_hub_empty()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def verify_hub_empty():

        def format_listener(listener):
            return 'Listener %r for greenlet %r with run callback %r' % (
                listener, listener.greenlet, getattr(listener.greenlet, 'run', None))

        from eventlet import hubs
        hub = hubs.get_hub()
        readers = hub.get_readers()
        writers = hub.get_writers()
        num_readers = len(readers)
        num_writers = len(writers)
        num_timers = hub.get_timers_count()
>       assert num_readers == 0 and num_writers == 0, \
            "Readers: %s (%d) Writers: %s (%d)" % (
                ', '.join(map(format_listener, readers)), num_readers,
                ', '.join(map(format_listener, writers)), num_writers,
            )
E       AssertionError: Readers: Listener FdListener('read', 17, <built-in method switch of GreenThread object at 0x7ffff5539d40>, <built-in method throw of GreenThread object at 0x7ffff5539d40>) for greenlet <GreenThread object at 0x7ffff5539d40 (otid=0x7ffff627e220) suspended active started> with run callback None (1) Writers:  (0)

tests/__init__.py:260: AssertionError
_________________ TestGreenSocket.test_raised_multiple_readers _________________
tests/__init__.py:208: in tearDown
    verify_hub_empty()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def verify_hub_empty():

        def format_listener(listener):
            return 'Listener %r for greenlet %r with run callback %r' % (
                listener, listener.greenlet, getattr(listener.greenlet, 'run', None))

        from eventlet import hubs
        hub = hubs.get_hub()
        readers = hub.get_readers()
        writers = hub.get_writers()
        num_readers = len(readers)
        num_writers = len(writers)
        num_timers = hub.get_timers_count()
>       assert num_readers == 0 and num_writers == 0, \
            "Readers: %s (%d) Writers: %s (%d)" % (
                ', '.join(map(format_listener, readers)), num_readers,
                ', '.join(map(format_listener, writers)), num_writers,
            )
E       AssertionError: Readers: Listener FdListener('read', 17, <built-in method switch of GreenThread object at 0x7ffff5539d40>, <built-in method throw of GreenThread object at 0x7ffff5539d40>) for greenlet <GreenThread object at 0x7ffff5539d40 (otid=0x7ffff627e220) suspended active started> with run callback None (1) Writers:  (0)

tests/__init__.py:260: AssertionError
____________________ TestGreenSocket.test_recv_into_timeout ____________________
tests/__init__.py:208: in tearDown
    verify_hub_empty()
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

    def verify_hub_empty():

        def format_listener(listener):
            return 'Listener %r for greenlet %r with run callback %r' % (
                listener, listener.greenlet, getattr(listener.greenlet, 'run', None))

        from eventlet import hubs
        hub = hubs.get_hub()
        readers = hub.get_readers()
        writers = hub.get_writers()
        num_readers = len(readers)
        num_writers = len(writers)
        num_timers = hub.get_timers_count()
>       assert num_readers == 0 and num_writers == 0, \
            "Readers: %s (%d) Writers: %s (%d)" % (
                ', '.join(map(format_listener, readers)), num_readers,
                ', '.join(map(format_listener, writers)), num_writers,
            )
E       AssertionError: Readers: Listener FdListener('read', 17, <built-in method switch of GreenThread object at 0x7ffff5539d40>, <built-in method throw of GreenThread object at 0x7ffff5539d40>) for greenlet <GreenThread object at 0x7ffff5539d40 (otid=0x7ffff627e220) suspended active started> with run callback None (1) Writers:  (0)

tests/__init__.py:260: AssertionError

[...]

=========================== short test summary info ============================
FAILED tests/greenio_test.py::TestGreenSocket::test_full_duplex - tests.TestIsTakingTooLong: 1
FAILED tests/greenio_test.py::TestGreenSocket::test_invalid_connection - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
FAILED tests/greenio_test.py::TestGreenSocket::test_nonblocking_accept_mark_as_reopened - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
FAILED tests/greenio_test.py::TestGreenSocket::test_raised_multiple_readers - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
FAILED tests/greenio_test.py::TestGreenSocket::test_recv_into_timeout - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
ERROR tests/greenio_test.py::TestGreenSocket::test_full_duplex - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
= 5 failed, 562 passed, 120 skipped, 18 deselected, 1163 warnings, 1 error in 48.02s =
```
### Additional context

The tests pass if one of these groups of tests are ignored:

- `test_full_duplex`

*or*

- `test_invalid_connection`
- `test_nonblocking_accept_mark_as_reopened`
- `test_raised_multiple_readers`
- `test_recv_into_timeout`

### Notify maintainers

- @SuperSandro2000

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.20231204.d08f638`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g95dxc3a9qslvkrmjbh8dqvbw8gwin1j-85zhg3l0s4cnw3n0a6p31gpkyljw8bv4-source`
```
---

Workaround overlay
```nix
  nixpkgs = {
    overlays = [
      (final: prev: {
        python311Full = prev.python311Full.override {
          packageOverrides = finalPkgs: prevPkgs: {
            # Disable failing tests https://github.com/NixOS/nixpkgs/issues/272430
            eventlet = prevPkgs.eventlet.overridePythonAttrs (prevAttrs: {
              disabledTests = prevAttrs.disabledTests ++ [
                "test_full_duplex"
              ];
            });
          };
        };
      })
    ];
  };
```
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272430
