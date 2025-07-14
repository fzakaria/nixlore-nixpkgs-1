From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cynthion: build FPGA bitstreams
Date: Mon, 14 Jul 2025 13:53:30 +0000
Message-ID: <418303.c3069703553@nixpkgs.nixlore.dev>
In-Reply-To: <418303@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303#issuecomment-3069703553
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418303`
Commit: `bcc72c6cef03742c78179663c86ebdd18819c917`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- python312Packages.cynthion
- python312Packages.cynthion.dist

---

Error logs: `x86_64-linux`

cynthion
<pre>           ~~~~~~~~~~^^^^^^
  File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/asyncio/base_events.py", line 712, in run_until_complete
    self.run_forever()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/asyncio/base_events.py", line 683, in run_forever
    self._run_once()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/asyncio/base_events.py", line 2042, in _run_once
    handle._run()
    ~~~~~~~~~~~^^
  File "/nix/store/djck7mx6jad1w0yy6zings96dyxanls6-python3-3.13.5/lib/python3.13/asyncio/events.py", line 89, in _run
    self._context.run(self._callback, *self._args)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rvwzfpms76cxv9hgl93iqnki866fcgl8-build_gateware.py", line 54, in build_bitstream
    sys.exit(1)
    ~~~~~~~~^^^
SystemExit: 1</pre>

python312Packages.cynthion
<pre>  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/base_events.py", line 799, in call_soon
    self._check_closed()
  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/base_events.py", line 545, in _check_closed
    raise RuntimeError('Event loop is closed')
RuntimeError: Event loop is closed
Exception ignored in: <function BaseSubprocessTransport.__del__ at 0x7ffff65f32e0>
Traceback (most recent call last):
  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/base_subprocess.py", line 126, in __del__
    self.close()
  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/base_subprocess.py", line 104, in close
    proto.pipe.close()
  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/unix_events.py", line 568, in close
    self._close(None)
  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/unix_events.py", line 592, in _close
    self._loop.call_soon(self._call_connection_lost, exc)
  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/base_events.py", line 799, in call_soon
    self._check_closed()
  File "/nix/store/gclk0nvp36gdc05v16ham4f86la5wnwi-python3-3.12.11/lib/python3.12/asyncio/base_events.py", line 545, in _check_closed
    raise RuntimeError('Event loop is closed')
RuntimeError: Event loop is closed</pre>
