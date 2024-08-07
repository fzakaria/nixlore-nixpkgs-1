From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flaresolverr package and module do not work
Date: Wed, 07 Aug 2024 20:14:58 +0000
Message-ID: <332776.c2274271120@nixpkgs.nixlore.dev>
In-Reply-To: <332776@nixpkgs.nixlore.dev>
References: <332776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332776#issuecomment-2274271120
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A tiny bit of insight after applying the changes from https://github.com/SeleniumHQ/selenium/pull/14354:
```bash
$ GLOBAL_DEFAULT_TIMEOUT=5 python src/flaresolverr.py
2024-08-07 22:45:12 INFO     FlareSolverr 3.3.21
2024-08-07 22:45:12 INFO     Testing web browser installation...
2024-08-07 22:45:12 INFO     Platform: Linux-6.10.2-x86_64-with-glibc2.39
2024-08-07 22:45:12 INFO     Chrome / Chromium path: /nix/store/qljylnjpb42m42rw5y8y68xd87jrlnd5-chromium-127.0.6533.72/bin/chromium
2024-08-07 22:45:12 INFO     Chrome / Chromium major version: 127
2024-08-07 22:45:12 INFO     Launching web browser...
2024-08-07 22:45:28 ERROR    Error starting Chrome: HTTPConnectionPool(host='localhost', port=54891): Read timed out. (read timeout=5.0)
Traceback (most recent call last):
  File "/home/paveloom/Playground/flaresolverr-env/FlareSolverr/src/utils.py", line 320, in get_user_agent
    driver = get_webdriver()
             ^^^^^^^^^^^^^^^
  File "/home/paveloom/Playground/flaresolverr-env/FlareSolverr/src/utils.py", line 223, in get_webdriver
    return driver
           ^^^^^^
UnboundLocalError: cannot access local variable 'driver' where it is not associated with a value

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/home/paveloom/Playground/flaresolverr-env/FlareSolverr/src/flaresolverr.py", line 108, in <module>
    flaresolverr_service.test_browser_installation()
  File "/home/paveloom/Playground/flaresolverr-env/FlareSolverr/src/flaresolverr_service.py", line 73, in test_browser_installation
    user_agent = utils.get_user_agent()
                 ^^^^^^^^^^^^^^^^^^^^^^
  File "/home/paveloom/Playground/flaresolverr-env/FlareSolverr/src/utils.py", line 326, in get_user_agent
    raise Exception("Error getting browser User-Agent. " + str(e))
Exception: Error getting browser User-Agent. cannot access local variable 'driver' where it is not associated with a value
```
