From: "nsfisis" <nsfisis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gomi: fetch version information from git repo instead of hard-coding
Date: Wed, 30 Apr 2025 14:50:16 +0000
Message-ID: <403076.patch.b305042e477e@nixpkgs.nixlore.dev>
In-Reply-To: <403076@nixpkgs.nixlore.dev>
References: <403076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403076/commits/b305042e477ed0c8325346de6c9c5775538fc762
X-GitHub-Login: nsfisis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index 44ab56e4ed60..84403bd18a61 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -12,21 +12,31 @@ buildGoModule rec {
     owner = "b4b4r07";
     repo = "gomi";
     tag = "v${version}";
-    hash = "sha256-FZCvUG6lQH8CFivV/hbIgGQx4FCk1UtreiWXTQVi4+4=";
+    hash = "sha256-0C+us4GO8Jd51ATaaf0aRU3NnhmDvu0I3qDDXBoaiXU=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      git show --format='%h' HEAD --quiet > ldflags_revision
+      date --utc --date="@$(git show --format='%ct' HEAD --quiet)" +'%Y-%m-%dT%H:%M:%SZ' > ldflags_buildDate
+      find . -type d -name .git -print0 | xargs -0 rm -rf
+    '';
   };
 
   vendorHash = "sha256-8aw81DKBmgNsQzgtHCsUkok5e5+LeAC8BUijwKVT/0s=";
 
   subPackages = [ "." ];
 
+  # Add version information fetched from the repository to ldflags.
   # https://github.com/babarot/gomi/blob/v1.6.0/.goreleaser.yaml#L20-L22
   ldflags = [
     "-X main.version=v${version}"
-    # cd path/to/gomi; git switch -d "v${version}"; git show --format='%h' HEAD --quiet
-    "-X main.revision=da44e9f"
-    # cd path/to/gomi; git switch -d "v${version}"; date --date="@$(git show --format='%ct' HEAD --quiet)" --utc +'%Y-%m-%dT%H:%M:%SZ'
-    "-X main.buildDate=2025-03-17T05:38:26Z"
   ];
+  preBuild = ''
+    ldflags+=" -X main.revision=$(cat ldflags_revision)"
+    ldflags+=" -X main.buildDate=$(cat ldflags_buildDate)"
+  '';
 
   meta = {
     description = "Replacement for UNIX rm command";
