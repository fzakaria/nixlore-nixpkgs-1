From: "c2main" <c2main@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: parser bug ? Unexpected error from `flake.nix`
Date: Fri, 04 Apr 2025 05:33:33 +0000
Message-ID: <395935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395935
X-GitHub-Login: c2main
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a `flake.nix` which is installed and working. I update a "ref" in the ìnputs` and then it failed. I don't see anything obvious. Branch does exists, and the remote is a gitea instance.

# first it's working

```bash
$ git checkout -- flake.nix
$ nix profile upgrade  setup
$ echo $?
0
```

# Just a minor change

```diff
$ git diff .
diff --git i/flake.nix w/flake.nix
index 4526f1d..2db5746 100644
--- i/flake.nix
+++ w/flake.nix
@@ -5,7 +5,7 @@
  inputs = {
     nixpkgs.url = "nixpkgs/nixos-24.11";
     flake-utils.url = "github:numtide/flake-utils";
     assets.url = "git+ssh://.....git?ref=main";
-    pandoc.url = "git+ssh://....git?ref=main";
+    pandoc.url = "git+ssh://....git?ref=revealjs";
     pandoc-easy.url = "git+ssh://...git?ref=nix";
   };

```
# And now it fails
 
```bash
$ nix profile upgrade  setup
error:
       … while updating the lock file of flake 'path:/home/....-setup?lastModified=1743743765&narHash=sha256-j3EjrXY5azOKIa079M5q%2B4zAdB6U5ZLGqHc2D8uNWos%3D'

       … while updating the flake input 'pandoc'

       error: syntax error, unexpected '=', expecting ';'
       at /nix/store/xxkh946gbqykcp1va0j3cmm3rs4qwry9-source/flake.nix:70:37:
           69|
           70|         apps.clean-pandoc = {
             |                                     ^
           71|           type = "app";

```

Same issue with `nix flake update`  in case you wonder.

# Versions

```
ii  nix-bin           2.24.12+dfsg-1 amd64        Purely functional package manager (binaries)
ii  nix-setup-systemd 2.24.12+dfsg-1 all          Purely functional package manager (systemd setup)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395935
