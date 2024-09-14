From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 1password unable to build
Date: Sat, 14 Sep 2024 10:42:26 +0000
Message-ID: <341801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341801
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This only happens on unstable.

```
❯ nix log /nix/store/x4s8fbgb14l2jqx2hq1si98bnxsi7r0q-security-wrapper-1Password-BrowserSupport-x86_64-unknown-linux-musl.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/x4s8fbgb14l2jqx2hq1si98bnxsi7r0q-security-wrapper-1Password-BrowserSupport-x86_64-unknown-linux-musl.drv^*'
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
/nix/store/kgc6yccw7qf063fyjjjql4qk4mnmscdd-x86_64-unknown-linux-musl-gcc-wrapper-13.3.0/bin/x86_64-unknown-linux-musl-gcc: line 182: NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_musl: unbound variable
```

### Steps To Reproduce

```nix
programs._1password.enable = true;
programs._1password-gui = {
  enable = true;
  package = pkgs._1password-gui;
  polkitPolicyOwners = [ cfg.username ];
};
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341801
