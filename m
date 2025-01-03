From: "justDeeevin" <justDeeevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goneovim: init at v0.6.11
Date: Fri, 03 Jan 2025 15:42:06 +0000
Message-ID: <370644.c2569436750@nixpkgs.nixlore.dev>
In-Reply-To: <370644@nixpkgs.nixlore.dev>
References: <370644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370644#issuecomment-2569436750
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not currently building. Unsure if goneovim has special build needs that `buildGoModule` doesn't meet, but the only error I'm seeing is an inexplicable call to a nonexistent function in one of the dependencies:

Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9ziark66yh5b4l7s74s29jwf0gwnf89z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3ygxc7qa2s7j1g97dad7zinw3mddiqs8-version.patch
patching file editor/version.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
Building subPackage ./cmd/goneovim
# github.com/akiyosi/goqtframelesswindow
vendor/github.com/akiyosi/goqtframelesswindow/qframelesswindow.go:131:7: undefined: NewQFramelessWindow
```
I wasn't able to build goneovim in a devshell either. Any ideas here?
