From: "TimoVerbrugghe" <TimoVerbrugghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 2.2.1 -> 3.0.2
Date: Wed, 10 Apr 2024 21:54:43 +0000
Message-ID: <299298.c2048499634@nixpkgs.nixlore.dev>
In-Reply-To: <299298@nixpkgs.nixlore.dev>
References: <299298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299298#issuecomment-2048499634
X-GitHub-Login: TimoVerbrugghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivarmedi Trying to already use this before it gets pulled into nixpkgs but hit a snag while trying to build nixos config with the existing patch. Quite new to this so maybe I'm doing something wrong here.

- Copied your new package.nix and the existing 001-add-nixpkgs-retroarch-cores.patch into a separate folder in my own git repository that contains my nix config.
- Added following to my nix config:

```
environment.systemPackages = with pkgs; [
    # Current emulationstation-de is old (2.2.1), so temporarily building the package 3.0.1 myself using the commit https://github.com/NixOS/nixpkgs/pull/299298 until it's pulled
    (pkgs.callPackage ./emulationstation-de/package.nix {})
  ];
```

But getting the following error during my nix build:

```
error: builder for '/nix/store/xkm29xdb0nv0rb1fjqlh9zh85yxgxwgv-emulationstation-de-3.0.1.drv' failed with exit code 2;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/c030601kvip9wia6lwahlnv510gkparw-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/xg9kfg1lkc47fvq1h3m4jsvbdgzdzk2n-001-add-nixpkgs-retroarch-cores.patch
       > patching file resources/systems/unix/es_find_rules.xml
       > Hunk #1 succeeded at 21 with fuzz 1 (offset -24 lines).
       > patch unexpectedly ends in middle of line
       > patch: **** malformed patch at line 16:
       >
       For full logs, run 'nix log /nix/store/xkm29xdb0nv0rb1fjqlh9zh85yxgxwgv-emulationstation-de-3.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/41q7wqy2zgpqqcwnl4fz2nkpa62n2xgc-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/phnp89syacxnkbdnwj072xn25mzf5skx-nixos-system-gamer-24.05.20240408.4cba8b5.drv' failed to build
```

Do you have the same?
