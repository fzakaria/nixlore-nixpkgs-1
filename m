From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ibus: improve error message for non-engine packages
Date: Sun, 02 Jun 2024 13:06:47 +0000
Message-ID: <316658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316658
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when setting the option i18n.inputMethod.ibus.engines to a non-engine, like this:
```
    i18n.inputMethod.ibus.engines = [ pkgs.sl ];
```
the error message would be quite misleading:
```
error: A definition for option `nodes.machine.i18n.inputMethod.ibus.engines."[definition 1-entry 1]"' is not of type `package'. Definition values:
- In `makeTest parameters': <derivation sl-5.05>
```
sl is rejected and yet it *is* a package.

This change improves the error message to this:
```
error: A definition for option `nodes.machine.i18n.inputMethod.ibus.engines."[definition 1-entry 1]"' is not of type `ibus-engine'. Definition values:
- In `makeTest parameters': <derivation sl-5.05>
```
cc @ttuegel @yanateras ibus maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/316658
base-commit: dadadb4c41be1dbd67dbe8a032feec714d67308c
