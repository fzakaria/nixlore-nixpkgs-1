From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Playwright 1.50.1
Date: Fri, 24 Jan 2025 10:29:53 +0000
Message-ID: <358638.c2612191518@nixpkgs.nixlore.dev>
In-Reply-To: <358638@nixpkgs.nixlore.dev>
References: <358638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358638#issuecomment-2612191518
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalekseev The chromium test is now broken (can't find the binary; firefox works fine). Currently a bit much on the plate, but will try to take a look asap
```

machine: must succeed: test_playwright chromium $NIX_MANUAL_DOCROOT
machine # Traceback (most recent call last):
machine #   File "/run/current-system/sw/bin/test_playwright", line 20, in <modu
le>
machine #     browser = getattr(p, browser_name).launch(**browser_kwargs)
machine #               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/ayjp0ad69x36g9z8x7bln7r3rfwjlxm4-python3-3.12.8-env
/lib/python3.12/site-packages/playwright/sync_api/_generated.py", line 14447, in
 launch
machine #     self._sync(
machine #   File "/nix/store/ayjp0ad69x36g9z8x7bln7r3rfwjlxm4-python3-3.12.8-env
/lib/python3.12/site-packages/playwright/_impl/_sync_base.py", line 115, in _syn
c
machine #     return task.result()
machine #            ^^^^^^^^^^^^^
machine #   File "/nix/store/ayjp0ad69x36g9z8x7bln7r3rfwjlxm4-python3-3.12.8-env
/lib/python3.12/site-packages/playwright/_impl/_browser_type.py", line 95, in la
unch
machine #     Browser, from_channel(await self._channel.send("launch", params))
machine #                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/ayjp0ad69x36g9z8x7bln7r3rfwjlxm4-python3-3.12.8-env
/lib/python3.12/site-packages/playwright/_impl/_connection.py", line 61, in send
machine #     return await self._connection.wrap_api_call(
machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
machine #   File "/nix/store/ayjp0ad69x36g9z8x7bln7r3rfwjlxm4-python3-3.12.8-env
/lib/python3.12/site-packages/playwright/_impl/_connection.py", line 528, in wra
p_api_call
machine #     raise rewrite_error(error, f"{parsed_st['apiName']}: {error}") fro
m None
machine # playwright._impl._errors.Error: BrowserType.launch: Chromium distribut
ion 'chrome' is not found at /opt/google/chrome/chrome
machine # Run "playwright install chrome"
machine: output: Running test on chromium --headless --disable-gpu

Test "Render Nix Manual in chromium" failed with error: "command `test_playwrigh
t chromium $NIX_MANUAL_DOCROOT` failed (exit code 1)"
```
