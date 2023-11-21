From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyqt6: 6.5.2 -> 6.6.0
Date: Tue, 21 Nov 2023 00:47:33 +0000
Message-ID: <264877.c1820037902@nixpkgs.nixlore.dev>
In-Reply-To: <264877@nixpkgs.nixlore.dev>
References: <264877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264877#issuecomment-1820037902
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is is both the run and build time closure of webengine that is affected. The library is not legitimately needed by the buildtime at all, but ends up in the runtime closure regardless.

Is that only the case after the rest of this PR is applied (i.e. only the non-ffado changes)? I can only confirm that it is a build-time reference on `master` but not a runtime reference

```
[I] lily@bina ~/s/nixpkgs (master)> nix why-depends --derivation nixpkgs#qt6.qtwebengine nixpkgs#python3Packages.pyqt5
/nix/store/c234l1a5fnbjnj82zc057g0y4kcbnn76-qtwebengine-6.6.0.drv
└───/nix/store/p9pxxma59bs82qzpy2i3a893g54jd66n-pipewire-0.3.80.drv
    └───/nix/store/ywzw9f4z9bnrvknshgw3z8qaa4sz56i1-ffado-2.4.7.drv
        └───/nix/store/1wb1aqidy2ldzb2h3qa8gaaf1cfdig4i-python3.11-PyQt5-5.15.9.drv
[I] lily@bina ~/s/nixpkgs (master)> nix why-depends nixpkgs#qt6.qtwebengine nixpkgs#python3Packages.pyqt5
'flake:nixpkgs#qt6.qtwebengine' does not depend on 'flake:nixpkgs#python3Packages.pyqt5'
```
