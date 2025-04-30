From: "nsfisis" <nsfisis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gomi: embed version information
Date: Wed, 30 Apr 2025 14:50:15 +0000
Message-ID: <403076.patch.76bf90e619c9@nixpkgs.nixlore.dev>
In-Reply-To: <403076@nixpkgs.nixlore.dev>
References: <403076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403076/commits/76bf90e619c96f0a3fab2ddd4d0a2b59aa8f0545
X-GitHub-Login: nsfisis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index 82f16f3de703..44ab56e4ed60 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -19,6 +19,15 @@ buildGoModule rec {
 
   subPackages = [ "." ];
 
+  # https://github.com/babarot/gomi/blob/v1.6.0/.goreleaser.yaml#L20-L22
+  ldflags = [
+    "-X main.version=v${version}"
+    # cd path/to/gomi; git switch -d "v${version}"; git show --format='%h' HEAD --quiet
+    "-X main.revision=da44e9f"
+    # cd path/to/gomi; git switch -d "v${version}"; date --date="@$(git show --format='%ct' HEAD --quiet)" --utc +'%Y-%m-%dT%H:%M:%SZ'
+    "-X main.buildDate=2025-03-17T05:38:26Z"
+  ];
+
   meta = {
     description = "Replacement for UNIX rm command";
     homepage = "https://github.com/b4b4r07/gomi";
