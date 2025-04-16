From: "Ingramz" <Ingramz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `updateScript`s performing `git commit` are confusing automated updates
Date: Wed, 16 Apr 2025 14:00:51 +0000
Message-ID: <399225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399225
X-GitHub-Login: Ingramz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was investigating why @r-ryantm was unable to submit pull requests for `bitwarden-desktop` package and why seemingly there were only update submissions from humans.

Package update log[1] for the package starts out fine and the entire `passthru.updateScript` execution finishes successfully, however when it tries to [create a commit of its own](https://github.com/nix-community/nixpkgs-update/blob/30ca7d55d05bfc99bfb04521ba09c26ccbec8625/src/Update.hs#L381), it gets confused because there is nothing to commit:
```
No auto update branch exists
Successfully finished processing
Received ExitFailure 1 when running
Raw command: git commit -am "bitwarden-desktop: 2025.2.0 -> 2025.3.1"
Standard output:

On branch auto-update/bitwarden-desktop
nothing to commit, working tree clean
```
When asking about it on nixpkgs-update Matrix, @PerchunPak quickly pointed out that the [update script also performs a commit](https://github.com/NixOS/nixpkgs/blob/2631b0b7abcea6e640ce31cd78ea58910d31e650/pkgs/by-name/bi/bitwarden-desktop/package.nix#L225). This perfectly explains why there is nothing to commit afterwards.

Searching for the last log line from update logs yielded the following packages that are affected in a similar manner:

* [bitwarden-desktop](https://github.com/NixOS/nixpkgs/blob/0d8cfebe1cfeeb4ea5638f80a9e93c7a1f367aef/pkgs/by-name/bi/bitwarden-desktop/package.nix#L225)
* [fcitx5](https://github.com/NixOS/nixpkgs/blob/0d8cfebe1cfeeb4ea5638f80a9e93c7a1f367aef/pkgs/tools/inputmethods/fcitx5/update.py#L38-L40)
* [swim / spade](https://github.com/NixOS/nixpkgs/blob/c0be0e2ade865d4f807248675ac1ce6a276803f3/pkgs/by-name/sp/spade/package.nix#L47)
* [tabnine](https://github.com/NixOS/nixpkgs/blob/c0be0e2ade865d4f807248675ac1ce6a276803f3/pkgs/by-name/ta/tabnine/update.sh#L46)
* [vulkan-headers](https://github.com/NixOS/nixpkgs/blob/c0be0e2ade865d4f807248675ac1ce6a276803f3/pkgs/by-name/vu/vulkan-headers/update.sh#L20-L24)
* [watchman](https://github.com/NixOS/nixpkgs/blob/0d8cfebe1cfeeb4ea5638f80a9e93c7a1f367aef/pkgs/by-name/wa/watchman/update.sh#L18-L22)

This is not an exhaustive list by any means and there [may be more packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%28%22--commit%22+OR+%22git+commit%22%29+path%3A%2F%5Epkgs%5C%2Fby-name%5C%2F%2F&type=code&p=1) that perform a commit as part of their update procedure.

As I understand the [contributing guide](https://github.com/NixOS/nixpkgs/blob/63c6285508cd6efc3a943d430f485878dfb116fe/pkgs/README.md#how-are-update-scripts-executed#how-are-update-scripts-executed) currently discourages, but doesn't strictly forbid update scripts from performing `git commit`. Perhaps there is some room for improvement to persuade the reader to be more considerate of the automation mechanism's own `git commit` here.

---

[1] Complete `bitwarden-desktop` update log.
```
bitwarden-desktop 0 -> 1
attrpath: bitwarden-desktop
Checking auto update branch...
[version] 
[version] generic version rewriter does not support multiple hashes
[rustCrateVersion] 
[rustCrateVersion] No cargoSha256 or cargoHash found
[golangModuleVersion] 
[golangModuleVersion] Not a buildGoModule package with vendorSha256 or vendorHash
[npmDepsVersion] 
[npmDepsVersion] skipping because derivation has updateScript
[updateScript] 
[updateScript] Success
[updateScript] this derivation will be built:
  /nix/store/a87bjj70y2h7df1aph89j9m32smax15i-packages.json.drv
building '/nix/store/a87bjj70y2h7df1aph89j9m32smax15i-packages.json.drv'...

Going to be running update for following packages:
 - bitwarden-desktop-2025.2.0

Press Enter key to continue...
Running update for:
Enqueuing group of 1 packages
 - bitwarden-desktop-2025.2.0: UPDATING ...
 - bitwarden-desktop-2025.2.0: DONE.

Packages updated!

Diff after rewrites:
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 44f33663d5cd..d988530cedb5 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -34,13 +34,13 @@ let
 in
 buildNpmPackage' rec {
   pname = "bitwarden-desktop";
-  version = "2025.2.0";
+  version = "2025.3.1";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     rev = "desktop-v${version}";
-    hash = "sha256-+RMeo+Kyum1WNm7citUe9Uk5yOtfhMPPlQRtnYL3Pj8=";
+    hash = "sha256-nwm9ENTB1V+koUA3M8XR8DegmPHwYoszYlWbcxA6aXY=";
   };
 
   patches = [
@@ -76,7 +76,7 @@ buildNpmPackage' rec {
     "--ignore-scripts"
   ];
   npmWorkspace = "apps/desktop";
-  npmDepsHash = "sha256-fYZJA6qV3mqxO2g+yxD0MWWQc9QYmdWJ7O7Vf88Qpbs=";
+  npmDepsHash = "sha256-PjlTGR+e8uDe9KKEvW7cq/wYHRBO16Cf3oHh37YcNFc=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit
@@ -86,7 +86,7 @@ buildNpmPackage' rec {
       cargoRoot
       patches
       ;
-    hash = "sha256-OldVFMI+rcGAbpDg7pHu/Lqbw5I6/+oXULteQ9mXiFc=";
+    hash = "sha256-zIzgVvtTUIPKeOG/v9/7ugIIAVhoMjQ8QJ0Cbj9uZsQ=";
   };
   cargoRoot = "apps/desktop/desktop_native";
 

No auto update branch exists
Successfully finished processing
Received ExitFailure 1 when running
Raw command: git commit -am "bitwarden-desktop: 2025.2.0 -> 2025.3.1"
Standard output:

On branch auto-update/bitwarden-desktop
nothing to commit, working tree clean
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399225
