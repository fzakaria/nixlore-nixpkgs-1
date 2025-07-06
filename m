From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: structuredAttrs breaks phases when nested lists are present in inputs
Date: Sun, 06 Jul 2025 18:10:47 +0000
Message-ID: <422989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422989
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example:

```
let
  pkgs = import ./. { };
in
pkgs.stdenv.mkDerivation {
  pname = "example";
  version = "0.0.1";

  dontUnpack = true;

  __structuredAttrs = true;

  buildInputs = [
    pkgs.meson
    [ pkgs.hello ]
  ];
}
```

With `[ pkgs.hello ]` in the inputs list, `mesonConfigurePhase` does not run. Removing it makes the phase run as intended. This is extremely footgunny and we need to fix that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422989
