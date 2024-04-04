From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sublime4,sublime-merge: Use --replace-fail
Date: Thu, 04 Apr 2024 13:47:55 +0000
Message-ID: <301551.patch.844536ef0992@nixpkgs.nixlore.dev>
In-Reply-To: <301551@nixpkgs.nixlore.dev>
References: <301551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301551/commits/844536ef0992170b52f2d39a3742bbcbb9dfee8d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also split the substitute call for legibility.
---
 pkgs/applications/editors/sublime/4/common.nix             | 7 ++++++-
 .../version-management/sublime-merge/common.nix            | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
index a0fade07b1c5..a7425863d898 100644
--- a/pkgs/applications/editors/sublime/4/common.nix
+++ b/pkgs/applications/editors/sublime/4/common.nix
@@ -158,7 +158,12 @@ stdenv.mkDerivation (rec {
     )
     + ''
       mkdir -p "$out/share/applications"
-      substitute "''$${primaryBinary}/${primaryBinary}.desktop" "$out/share/applications/${primaryBinary}.desktop" --replace "/opt/${primaryBinary}/${primaryBinary}" "${primaryBinary}"
+
+      substitute \
+        "''$${primaryBinary}/${primaryBinary}.desktop" \
+        "$out/share/applications/${primaryBinary}.desktop" \
+        --replace-fail "/opt/${primaryBinary}/${primaryBinary}" "${primaryBinary}"
+
       for directory in ''$${primaryBinary}/Icon/*; do
         size=$(basename $directory)
         mkdir -p "$out/share/icons/hicolor/$size/apps"
diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
index 4773af014ae4..39157edf809b 100644
--- a/pkgs/applications/version-management/sublime-merge/common.nix
+++ b/pkgs/applications/version-management/sublime-merge/common.nix
@@ -161,7 +161,12 @@ stdenv.mkDerivation (rec {
     )
     + ''
       mkdir -p "$out/share/applications"
-      substitute "''$${primaryBinary}/${primaryBinary}.desktop" "$out/share/applications/${primaryBinary}.desktop" --replace "/opt/${primaryBinary}/${primaryBinary}" "${primaryBinary}"
+
+      substitute \
+        "''$${primaryBinary}/${primaryBinary}.desktop" \
+        "$out/share/applications/${primaryBinary}.desktop" \
+        --replace-fail "/opt/${primaryBinary}/${primaryBinary}" "${primaryBinary}"
+
       for directory in ''$${primaryBinary}/Icon/*; do
         size=$(basename $directory)
         mkdir -p "$out/share/icons/hicolor/$size/apps"
