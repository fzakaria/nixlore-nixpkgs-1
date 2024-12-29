From: "mevatron" <mevatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: esphome
Date: Sun, 29 Dec 2024 01:16:13 +0000
Message-ID: <368972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368972
X-GitHub-Login: mevatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build *esphome* on nixpkgs-unstable

## Build log

Build Log
```
error: builder for '/nix/store/fpc3lv67zm078hrwj0svhvnqd471r848-esphome-2024.12.2.drv' failed with exit code 1;
       last 25 log lines:
       > tests/unit_tests/test_cpp_helpers.py ....                                [ 82%]
       > tests/unit_tests/test_helpers.py ....................................... [ 90%]
       > .....................                                                    [ 94%]
       > tests/unit_tests/test_wizard.py ......................                   [ 99%]
       > tests/unit_tests/test_yaml_util.py ....                                  [100%]
       >
       > =================================== FAILURES ===================================
       > ______________________________ test_devices_page _______________________________
       >
       > dashboard = <dashboard.test_web_server.DashboardTestHelper object at 0x7ffff4865a30>
       >
       >     @pytest.mark.asyncio
       >     async def test_devices_page(dashboard: DashboardTestHelper) -> None:
       >         response = await dashboard.fetch("/devices")
       >         assert response.code == 200
       >         assert response.headers["content-type"] == "application/json"
       >         json_data = json.loads(response.body.decode())
       >         configured_devices = json_data["configured"]
       > >       first_device = configured_devices[0]
       > E       IndexError: list index out of range
       >
       > tests/dashboard/test_web_server.py:78: IndexError
       > =========================== short test summary info ============================
       > FAILED tests/dashboard/test_web_server.py::test_devices_page - IndexError: list index out of range
       > ======================== 1 failed, 480 passed in 11.67s ========================
       For full logs, run 'nix log /nix/store/fpc3lv67zm078hrwj0svhvnqd471r848-esphome-2024.12.2.drv'.
error: 1 dependencies of derivation '/nix/store/bv8s1lba084wkmir5vb3z909qdr8ia74-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zv43sh7ylswawjyp5wwlsl10k7fr2m3b-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5dnia2dnpqxpwfdhddycmi3xsicq7kqb-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r2syd2gqgyg70vhvh1fxbrk9s34fp7lv-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rij7d3frhzmdj1911fqajha1w4q4k4i1-nixos-system-jupiter-24.11.20241227.d49da4c.drv' failed to build
```
## Additional context

This occurred using the following nixpkgs-unstable `flake.lock`
```
    "nixpkgs-unstable": {
      "locked": {
        "lastModified": 1735291276,
        "narHash": "sha256-NYVcA06+blsLG6wpAbSPTCyLvxD/92Hy4vlY9WxFI1M=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "634fd46801442d760e09493a794c4f15db2d0cbb",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20241220.1c6e20d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/b8l3ndracmly9kyylawrnk32lsrjfy3j-source`
 ```
## Notify maintainers

@mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368972
