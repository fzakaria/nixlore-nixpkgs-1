From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Vaultwarden 1.30.0
Date: Tue, 07 Nov 2023 09:54:25 +0000
Message-ID: <265818.c1798170911@nixpkgs.nixlore.dev>
In-Reply-To: <265818@nixpkgs.nixlore.dev>
References: <265818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265818#issuecomment-1798170911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think selenium is broken
```
subtest: use the web interface to sign up, log in, and save a password
server: must succeed: PYTHONUNBUFFERED=1 test-runner | systemd-cat -t test-runner
server # Traceback (most recent call last):
server #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/driver_finder.py", line 38, in get_path
server #     path = SeleniumManager().driver_location(options) if path is None else path
server #            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
server #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/selenium_manager.py", line 78, in driver_location
server #     args = [str(self.get_binary()), "--browser", browser]
server #                 ^^^^^^^^^^^^^^^^^
server #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/selenium_manager.py", line 57, in get_binary
server #     if not path.is_file() and os.environ["CONDA_PREFIX"]:
server #                               ~~~~~~~~~~^^^^^^^^^^^^^^^^
server #   File "<frozen os>", line 679, in __getitem__
server # KeyError: 'CONDA_PREFIX'
server # 
server # The above exception was the direct cause of the following exception:
server # 
server # Traceback (most recent call last):
server #   File "/run/current-system/sw/bin/test-runner", line 11, in <module>
server #     driver = Firefox(options=options)
server #              ^^^^^^^^^^^^^^^^^^^^^^^^
server #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/firefox/webdriver.py", line 59, in __init__
server #     self.service.path = DriverFinder.get_path(self.service, options)
server #                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
server #   File "/nix/store/jdm5chqkmh3z0wbip7r165fas3bfg1y4-python3-3.11.5-env/lib/python3.11/site-packages/selenium/webdriver/common/driver_finder.py", line 41, in get_path
server #     raise NoSuchDriverException(msg) from err
server # selenium.common.exceptions.NoSuchDriverException: Message: Unable to obtain driver for firefox using Selenium Manager.; For documentation on this error, please visit: https://www.selenium.dev/documentation/webdriver/troubleshooting/errors/driver_location
server # 
```
