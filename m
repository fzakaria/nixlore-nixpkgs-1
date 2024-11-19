From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kicad's Python: "import ssl" -> libcrypto.so.3: version `OPENSSL_3.3.0' not found
Date: Tue, 19 Nov 2024 17:18:55 +0000
Message-ID: <357336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357336
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'd like to use the [kicad-jlcpcb-tools](https://github.com/Bouni/kicad-jlcpcb-tools) plugin in Kicad. But when I click "Download" in the plugin, I get the error: "Failed to download the JLCPCB database, Can't connect to HTTPS URL because the SSL module is not available."

I tried running `import ssl` in Kicad's Python console, and it throws this error:

> ImportError: /nix/store/qq6h30pwsjwjgpm5a8g268idsm5rjfw6-openssl-3.0.14/lib/libcrypto.so.3: version `OPENSSL_3.3.0' not found (required by /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/lib/python3.12/lib-dynload/_ssl.cpython-312-x86_64-linux-gnu.so)


## Steps To Reproduce

Steps to reproduce the behavior:

1. Install a current kicad (the current main fails for me, likely related to #335003, I've been using `nix run nixpkgs/fcb54ddcc974cff59bdfb7c1ac9e080299763d2d#kicad`).
2. Open the PCB Editor and click on Tools -> Scripting Console.
3. Run `import ssl`.

## Expected behavior

Using SSL in Python plugin should work.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

## Notify maintainers

@evils

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357336
