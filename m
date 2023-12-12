From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages: all outPaths should be evaluate-able
Date: Tue, 12 Dec 2023 17:11:50 +0000
Message-ID: <273794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273794
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...even for packages marked "broken".

Reflecting on https://github.com/NixOS/nixpkgs/pull/273781, our error handling should obviously take Ofborg into account, as well as try not to break interfaces that users outside nixpkgs might expect. One way to go could be:

- No `throw`s, only `meta.broken`. Users can override `meta.broken`
- Broken packages shall still evaluate with `allowBroken = true`: they'll have a valid `outPath`, but their builds would always fail.
- In particular, when there's a `src` missing for a `sourceProvenance = [ binaryNativeCode ]` package (e.g. depending on the platform), we should set `src` to a valid fake value, e.g.`null`. In contrast, this `fetchurl` throws: https://github.com/NixOS/nixpkgs/blob/076fc3ad3158bdf0b04374570dfaa30fd0aaf9a9/pkgs/development/cuda-modules/generic-builders/manifest.nix#L112-L117
- Optionally: prefer static structure for attribute sets when possible, cf. https://github.com/NixOS/nixpkgs/issues/266475. This may also be related to recursion issues

@NixOS/cuda-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273794
