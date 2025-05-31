From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins: Why was pycharm-community removed from all the plugins in plugins.json?
Date: Sat, 31 May 2025 22:00:04 +0000
Message-ID: <412715.c2925798386@nixpkgs.nixlore.dev>
In-Reply-To: <412715@nixpkgs.nixlore.dev>
References: <412715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412715#issuecomment-2925798386
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is probably also a solution to your problem for now: Try switching to `pycharm-professional`.

Yep that build for
```nix
pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.pycharm-professional ["nixidea"]
```
but sadly not for
```nix
pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.pycharm-professional ["nixidea" "github-copilot"]
```

I get this error log, just not quite sure what it means 🤷‍♂️
```text
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6dzh58vcnbgp8qssvrcwv7vpal2a82cn-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
expr: syntax error: unexpected argument '41911289'
```
