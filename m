From: "BenediktSeidl" <BenediktSeidl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Python Playwright with Browser
Date: Sat, 01 Feb 2025 14:49:35 +0000
Message-ID: <268004.c2628981672@nixpkgs.nixlore.dev>
In-Reply-To: <268004@nixpkgs.nixlore.dev>
References: <268004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268004#issuecomment-2628981672
X-GitHub-Login: BenediktSeidl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem still persists.

When executing
```
python -c "
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    p.firefox.launch()"
```
The following error will be shown:
```
Traceback (most recent call last):
  File "<string>", line 4, in <module>
  File "/nix/store/1aw5hsnk4pqf1wy3chm32gf1rshingnz-python3-3.12.8-env/lib/python3.12/site-packages/playwright/sync_api/_generated.py", line 14440, in launch
    self._sync(
  File "/nix/store/1aw5hsnk4pqf1wy3chm32gf1rshingnz-python3-3.12.8-env/lib/python3.12/site-packages/playwright/_impl/_sync_base.py", line 115, in _sync
    return task.result()
           ^^^^^^^^^^^^^
  File "/nix/store/1aw5hsnk4pqf1wy3chm32gf1rshingnz-python3-3.12.8-env/lib/python3.12/site-packages/playwright/_impl/_browser_type.py", line 95, in launch
    Browser, from_channel(await self._channel.send("launch", params))
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1aw5hsnk4pqf1wy3chm32gf1rshingnz-python3-3.12.8-env/lib/python3.12/site-packages/playwright/_impl/_connection.py", line 59, in send
    return await self._connection.wrap_api_call(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1aw5hsnk4pqf1wy3chm32gf1rshingnz-python3-3.12.8-env/lib/python3.12/site-packages/playwright/_impl/_connection.py", line 520, in wrap_api_call
    raise rewrite_error(error, f"{parsed_st['apiName']}: {error}") from None
playwright._impl._errors.Error: BrowserType.launch: Executable doesn't exist at /home/name/.cache/ms-playwright/firefox-1465/firefox/firefox
╔════════════════════════════════════════════════════════════╗
║ Looks like Playwright was just installed or updated.       ║
║ Please run the following command to download new browsers: ║
║                                                            ║
║     playwright install                                     ║
║                                                            ║
║ <3 Playwright Team                                         ║
╚════════════════════════════════════════════════════════════╝
```
My current workaround is (as teto indicated):
```
{
  description = "playwright";
  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.passthru.browsers}";  # <---- FIX
          buildInputs = [
            (pkgs.python3.withPackages (
              python-pkgs: with python-pkgs; [
                playwright
              ]
            ))
          ];
        };
      }
    );
}
```
