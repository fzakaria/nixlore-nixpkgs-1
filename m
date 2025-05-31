From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: notmuch
Date: Sat, 31 May 2025 00:29:52 +0000
Message-ID: <412498.c2923802261@nixpkgs.nixlore.dev>
In-Reply-To: <412498@nixpkgs.nixlore.dev>
References: <412498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412498#issuecomment-2923802261
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work around:

```nix
  nixpkgs.overlays = [
    (final: prev: {
      notmuch = prev.notmuch.overrideAttrs (previousAttrs: {
        name = "notmuch";
        src = pkgs.fetchFromGitHub {
          owner = "notmuch";
          repo = "notmuch";
          rev = "0.39";
          hash = "sha256-hFLZU7Mxo11LoHXnCQhh+XbI24dVVhq1l5PO3CFfCeM=";
        };
      });
    })
  ];
```

Unfortunately this breaks the Python package for reasons I don't quite understand just yet.

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xhc7a2s1n6chwfymjpra8mpa6vwjax5p-source
source root is notmuch-0.39/contrib/python-legacy
chmod: cannot access 'notmuch-0.39/contrib/python-legacy': No such file or directory
```
