From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openai (fails 2 tests)
Date: Tue, 13 Feb 2024 20:51:52 +0000
Message-ID: <288420.c1942479661@nixpkgs.nixlore.dev>
In-Reply-To: <288420@nixpkgs.nixlore.dev>
References: <288420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288420#issuecomment-1942479661
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't due to any change in the openai package, as I just tried building 1.10.0 (the version in nixpkgs when it was last working) with current nixos-unstable f9d39fb9aff0efee4a3d5f4a6d7c17701d38a1d8 and got the same two `test_copy_build_request` failures. For reference, the test is here : https://github.com/openai/openai-python/blob/7f9e85017a0959e3ba07834880d92c748f8f67ab/tests/test_client.py#L184

Not sure how to investigate this further - is it a change in nixpkg's python, stdenv, something else? The complete log with the captured "memory leaks" (550 bytes each) is here:
```
=================================== FAILURES ===================================
______________________ TestOpenAI.test_copy_build_request ______________________
tests/test_client.py:244: in test_copy_build_request
    raise AssertionError()
E   AssertionError
----------------------------- Captured stdout call -----------------------------
MEMORY LEAK: <frozen runpy>:198: size=550 B (+550 B), count=10 (+10), average=55 B
<frozen runpy>:198
<frozen runpy>:88
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/pytest/__main__.py:5
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:192
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:169
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:318
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:271
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:325
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:350
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:114
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:133
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:222
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:261
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:341
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:262
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:169
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:1792
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:194
/build/source/tests/test_client.py:201
/build/source/tests/test_client.py:189
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:481
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:430
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:354
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:117
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:134
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:261
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:462
/nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/lib/python3.11/re/__init__.py:223
MEMORY LEAK: <frozen runpy>:198: size=550 B (+550 B), count=10 (+10), average=55 B
<frozen runpy>:198
<frozen runpy>:88
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/pytest/__main__.py:5
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:192
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:169
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:318
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:271
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:325
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:350
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:114
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:133
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:222
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:261
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:341
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:262
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:169
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:1792
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:194
/build/source/tests/test_client.py:201
/build/source/tests/test_client.py:189
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:481
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:430
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:354
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:117
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:134
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:244
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:462
/nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/lib/python3.11/re/__init__.py:223
MEMORY LEAK: <frozen runpy>:198: size=550 B (+550 B), count=10 (+10), average=55 B
<frozen runpy>:198
<frozen runpy>:88
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/pytest/__main__.py:5
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:192
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:169
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:318
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:271
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:325
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:350
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:114
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:133
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:222
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:261
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:341
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:262
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:169
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:1792
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:194
/build/source/tests/test_client.py:201
/build/source/tests/test_client.py:189
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:481
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:427
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:115
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:244
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:462
/nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/lib/python3.11/re/__init__.py:223
------------------------------ Captured log call -------------------------------
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
DEBUG    openai._base_client:_base_client.py:439 Request options: {'method': 'get', 'url': '/foo'}
___________________ TestAsyncOpenAI.test_copy_build_request ____________________
tests/test_client.py:944: in test_copy_build_request
    raise AssertionError()
E   AssertionError
----------------------------- Captured stdout call -----------------------------
MEMORY LEAK: <frozen runpy>:198: size=550 B (+550 B), count=10 (+10), average=55 B
<frozen runpy>:198
<frozen runpy>:88
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/pytest/__main__.py:5
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:192
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:169
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:318
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:271
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:325
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/main.py:350
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:114
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:133
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:222
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:261
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:341
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:262
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/runner.py:169
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:1792
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py:119
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py:102
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/python.py:194
/build/source/tests/test_client.py:901
/build/source/tests/test_client.py:889
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:481
/nix/store/d0czav9c5ymwc66vvad7d39rngvb4gg4-python3.11-openai-1.12.0/lib/python3.11/site-packages/openai/_base_client.py:430
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:354
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urls.py:117
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:134
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:261
/nix/store/v8drd8w36p5l1f6vm7dw9qh4dn7xwxix-python3.11-httpx-0.26.0/lib/python3.11/site-packages/httpx/_urlparse.py:462
/nix/store/y027d3bvlaizbri04c1bzh28hqd6lj01-python3-3.11.7/lib/python3.11/re/__init__.py:223
MEMORY LEAK: <frozen runpy>:198: size=550 B (+550 B), count=10 (+10), average=55 B
<frozen runpy>:198
<frozen runpy>:88
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/pytest/__main__.py:5
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:192
/nix/store/pskzm9d22yd40mwp7akhidihvcb3gq4r-python3.11-pytest-7.4.4/lib/python3.11/site-packages/_pytest/config/__init__.py:169
/nix/store/bqrvdg3qgwd5815zdsza6p939lzmgy63-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py:501
```
