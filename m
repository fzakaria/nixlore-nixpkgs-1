From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Sun, 14 Jul 2024 05:32:59 +0000
Message-ID: <325673.c2227201874@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2227201874
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using open-webui 0.3.8 in nixpkgs, and now the search capability is available and will not cause coredump. but sometimes there is error stacktrace printed:

```
post request handler error
Traceback (most recent call last):
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/async_server.py", line 306, in handle_request
    await socket.handle_post_request(environ)
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/async_socket.py", line 109, in handle_post_request
    p = payload.Payload(encoded_payload=body)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/payload.py", line 13, in __init__
    self.decode(encoded_payload)
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/payload.py", line 44, in decode
    raise ValueError('Too many packets in payload')
ValueError: Too many packets in payload
ERROR:engineio.server:post request handler error
Traceback (most recent call last):
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/async_server.py", line 306, in handle_request
    await socket.handle_post_request(environ)
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/async_socket.py", line 109, in handle_post_request
    p = payload.Payload(encoded_payload=body)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/payload.py", line 13, in __init__
    self.decode(encoded_payload)
  File "/nix/store/hza544rqa6xrn0mmkrga9jq4bbdrxia1-python3.12-python-engineio-4.9.1/lib/python3.12/site-packages/engineio/payload.py", line 44, in decode
    raise ValueError('Too many packets in payload')
```
