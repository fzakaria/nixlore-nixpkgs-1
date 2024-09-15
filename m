From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Sun, 15 Sep 2024 14:26:48 +0000
Message-ID: <298944.c2351617348@nixpkgs.nixlore.dev>
In-Reply-To: <298944@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#issuecomment-2351617348
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as you mentioned the test times out:
```
j-playwr" label="kernel")
       > machine # [  124.647449] systemd[1]: Starting Time & Date Service...
       > machine # [  126.904631] systemd[1]: Started Time & Date Service.
       > machine # [  126.934164] dbus-daemon[653]: [system] Successfully activated service 'org.freedesktop.timedate1'
       > machine # [  157.174692] systemd[1]: systemd-timedated.service: Deactivated successfully.
       > machine # Traceback (most recent call last):
       > machine #   File "/run/current-system/sw/bin/test_playwright", line 17, in <module>
       > machine #     page.goto(url)
       > machine #   File "/nix/store/msfqw0563xsj18m3kyf3p46snfpb35vx-python3-3.12.5-env/lib/python3.12/site-packages/playwright/sync_api/_generated.py", line 8838, in goto
       > machine #     self._sync(
       > machine #   File "/nix/store/msfqw0563xsj18m3kyf3p46snfpb35vx-python3-3.12.5-env/lib/python3.12/site-packages/playwright/_impl/_sync_base.py", line 115, in _sync
       > machine #     return task.result()
       > machine #            ^^^^^^^^^^^^^
       > machine #   File "/nix/store/msfqw0563xsj18m3kyf3p46snfpb35vx-python3-3.12.5-env/lib/python3.12/site-packages/playwright/_impl/_page.py", line 524, in goto
       > machine #     return await self._main_frame.goto(**locals_to_params(locals()))
       > machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > machine #   File "/nix/store/msfqw0563xsj18m3kyf3p46snfpb35vx-python3-3.12.5-env/lib/python3.12/site-packages/playwright/_impl/_frame.py", line 145, in goto
       > machine #     await self._channel.send("goto", locals_to_params(locals()))
       > machine #   File "/nix/store/msfqw0563xsj18m3kyf3p46snfpb35vx-python3-3.12.5-env/lib/python3.12/site-packages/playwright/_impl/_connection.py", line 59, in send
       > machine #     return await self._connection.wrap_api_call(
       > machine #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > machine #   File "/nix/store/msfqw0563xsj18m3kyf3p46snfpb35vx-python3-3.12.5-env/lib/python3.12/site-packages/playwright/_impl/_connection.py", line 514, in wrap_api_call
       > machine #     raise rewrite_error(error, f"{parsed_st['apiName']}: {error}") from None
       > machine # playwright._impl._errors.TimeoutError: Page.goto: Timeout 30000ms exceeded.
       > machine # Call log:
       > machine # navigating to "file:///nix/store/azz1449djvdy9i2dsln3fa7x4hfvgdbj-nix-2.18.5-doc/share/doc/nix/manual/index.html", waiting until "load"
       > machine # 
       > machine: output: Running test on firefox
       >
       > Test "Render Nix Manual in firefox" failed with error: "command `test_playwright firefox $NIX_MANUAL_DOCROOT` failed (exit code 1)"
       > cleanup
```
