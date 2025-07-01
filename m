From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.omnom: test snapshot workflow
Date: Tue, 01 Jul 2025 08:31:01 +0000
Message-ID: <420506.rc2176823334@nixpkgs.nixlore.dev>
In-Reply-To: <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
References: <420506@nixpkgs.nixlore.dev> <420506.patch.9208872b04d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420506#discussion_r2176823334
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +31,131 @@ in
> [...]
> +      login_url = match[1].replace("0.0.0.0", "127.0.0.1")
> +
> +      output = server.succeed("omnom create-token user addon")
> +      match = re.search(r"Token (.+?) created", output)
> +      assert match is not None, "Addon token not found"
> +      token = match[1]
> +
> +      server.succeed(f"selenium-script 'http://{login_url}' '{token}' '{service_url}'")

The test is apparently failing, even with #421398 applied:
```
server # Traceback (most recent call last):
server #   File "/run/current-system/sw/bin/selenium-script", line 60, in <module>
server #     wait.until(EC.visibility_of_element_located((By.CSS_SELECTOR, ".bookmark__container")))
server #     ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
server #   File "/nix/store/wwz5ps5anhdi2rsv28vaczyh941jhxj7-python3-3.13.4-env/lib/python3.13/site-packages/selenium/webdriver/support/wait.py", line 146, in until
server #     raise TimeoutException(message, screen, stacktrace)
server # selenium.common.exceptions.TimeoutException: Message:
server # Stacktrace:
server # RemoteError@chrome://remote/content/shared/RemoteError.sys.mjs:8:8
server # WebDriverError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:199:5
server # NoSuchElementError@chrome://remote/content/shared/webdriver/Errors.sys.mjs:552:5
server # dom.find/</<@chrome://remote/content/shared/DOM.sys.mjs:136:16
server # 
server: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 20, in <module>
!!!     server.succeed(f"selenium-script 'http://{login_url}' '{token}' '{service_url}'")
!!! 
!!! RequestedAssertionFailed: command `selenium-script 'http://127.0.0.1:9090/login?token=232485372a9e6e1759e74eebb18f02fafdab02b62637c0a29501059c1ff2a49f' '5b127491d8bbe84dbbd1523f1b3ad05f4fd22fed639348ad717ee6526df0837c' 'http://127.0.0.1:9090'` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)
```
