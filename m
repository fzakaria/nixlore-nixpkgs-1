From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pynzbgetapi: init at 0.4.0
Date: Tue, 08 Jul 2025 04:45:35 +0000
Message-ID: <423389.c3047338884@nixpkgs.nixlore.dev>
In-Reply-To: <423389@nixpkgs.nixlore.dev>
References: <423389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423389#issuecomment-3047338884
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423389`
Commit: `5bd31ba356bf7c64c333ddb0015c369dc2573285`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.nzbget

  :white_check_mark: 4 packages built:

- python312Packages.pynzbgetapi
- python312Packages.pynzbgetapi.dist
- python313Packages.pynzbgetapi
- python313Packages.pynzbgetapi.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.nzbget
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ...<4 lines>...
        config_entry.data[CONF_PORT],
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/dp7hdcnj30j43srndylv76jfl5jlhx3s-python3.13-pynzbgetapi-0.4.0/lib/python3.13/site-packages/pynzbgetapi/__init__.py", line 38, in __init__
    url = f"http{http_mode}://{quote(username)}:{quote(password)}@{host}:{port}{urlbase}/xmlrpc"
                                                 ~~~~~^^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/urllib/parse.py", line 927, in quote
    return quote_from_bytes(string, safe)
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/urllib/parse.py", line 957, in quote_from_bytes
    raise TypeError("quote_from_bytes() expected bytes")
TypeError: quote_from_bytes() expected bytes
=========================== short test summary info ============================
FAILED tests/components/nzbget/test_config_flow.py::test_user_form - AssertionError: assert <FlowResultType.ABORT: 'abort'> is <FlowResultType.C...
FAILED tests/components/nzbget/test_config_flow.py::test_user_form_show_advanced_options - AssertionError: assert <FlowResultType.ABORT: 'abort'> is <FlowResultType.C...
FAILED tests/components/nzbget/test_config_flow.py::test_user_form_cannot_connect - AssertionError: assert <FlowResultType.ABORT: 'abort'> is <FlowResultType.F...
FAILED tests/components/nzbget/test_init.py::test_async_setup_raises_entry_not_ready - AssertionError: assert <ConfigEntryState.SETUP_ERROR: 'setup_error'> is <Co...
========================= 4 failed, 6 passed in 0.50s ==========================</pre>
