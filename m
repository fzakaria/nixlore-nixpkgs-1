From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Tue, 16 Sep 2025 18:27:27 +0000
Message-ID: <364094.c3299882522@nixpkgs.nixlore.dev>
In-Reply-To: <364094@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#issuecomment-3299882522
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sweethome3d.application` is broken in PR #443523.

```
unpacking source archive /nix/store/9k2w3xz2jwzxslpv1hmwh24li91svqq2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/w90z1kc6rb1fb948cmixfivnkd8kb1nx-build-xml.patch
patching file build.xml
applying patch /nix/store/4jgimkn3f6s49z70v4lblj8a6xz5y52l-config.patch
patching file 'install/macosx/Sweet Home 3D/Contents/app/SweetHome3D.cfg'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Failed to locateorg.apache.tools.ant.Main
ant.home: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant
Classpath: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher JAR: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant/lib/ant-launcher.jar
Launcher Directory: /nix/store/65sjxxv5836kgsmsk8sib0c93bvyb0vq-ant-1.10.15/share/ant/lib
```

This PR may resolve that issue.
