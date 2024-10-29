From: "cxandru" <cxandru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jetbrains Rider loading a project has startup failure because of mismatch in file names
Date: Tue, 29 Oct 2024 11:03:54 +0000
Message-ID: <352083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352083
X-GitHub-Login: cxandru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If you start `jetbrains.rider` (on latest unstable, I'm using a flake) and try to open an F# project (though it's not F#-specific), you get the error:
```
WARN - #o.j.p.t.TextMateService - Cannot find referenced file `./syntaxes/asp-vb-net.tmLanguage.json` in bundle `/nix/store/24a2dsfmprqcirxbwj2b59gdsyrv3q67-rider-2024.2.7/rider/plugins/textmate/lib/bundles/vb
```
and then the project can't start. The file in the nix-store exists, but is called `asp-vb-net.tmlanguage.json` (so un-CamelCase'd).

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352083
