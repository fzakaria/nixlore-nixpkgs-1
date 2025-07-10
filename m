From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: ignores uncomitted changes - different behavior from non-ng
Date: Thu, 10 Jul 2025 11:03:02 +0000
Message-ID: <424014.c3056949364@nixpkgs.nixlore.dev>
In-Reply-To: <424014@nixpkgs.nixlore.dev>
References: <424014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424014#issuecomment-3056949364
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely works for me:
```
$ git diff
diff --git i/modules/home-manager/cli/default.nix w/modules/home-manager/cli/default.nix
index 3c95acde..4a1c3847 100644
--- i/modules/home-manager/cli/default.nix
+++ w/modules/home-manager/cli/default.nix
@@ -42,7 +42,7 @@ in
         diffutils
         dos2unix
         dua
-        each
+        #each
         ffmpeg
         file
         findutils

$ nixos-rebuild build-vm --flake .#zachune-nixos
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
Done. The virtual machine can be started by running /nix/store/jck6m97caal4xhd8pnnxs2q63d1byl6b-nixos-vm/bin/run-zachune-nixos-vm
```
In the VM:
https://github.com/user-attachments/assets/1c904f1d-81c1-46bc-9115-5403e2f19f37
