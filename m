From: "TECHNOFAB11" <TECHNOFAB11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Sat, 01 Jun 2024 16:39:10 +0000
Message-ID: <314998.c2143508747@nixpkgs.nixlore.dev>
In-Reply-To: <314998@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#issuecomment-2143508747
X-GitHub-Login: TECHNOFAB11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this and it works great btw!
Will try this on my servers to see if it works in Kubernetes aswell, but as podman works it should work with containerd aswell.

```nix
# input:
    nixpkgs-qemu-patch.url = "github:jcaesar/fork2pr-nixpkgs/pr-6";

# config:
    binfmt.emulatedSystems = ["aarch64-linux"];
    binfmt.registrations.aarch64-linux = let
      pkgs_patch = import inputs.nixpkgs-qemu-patch {
        inherit system;
      };
    in {
      interpreter = "${pkgs_patch.pkgsStatic.qemu-user}/bin/qemu-aarch64";
      wrapInterpreterInShell = false;
      fixBinary = true;
      openBinary = true;
      matchCredentials = true;
      preserveArgvZero = true;
    };
```
