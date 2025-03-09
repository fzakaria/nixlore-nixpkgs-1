From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpvScripts.eisa01: avoid downloading screenshots and videos
Date: Sun, 09 Mar 2025 18:18:43 +0000
Message-ID: <388497.patch.b077ad8b8904@nixpkgs.nixlore.dev>
In-Reply-To: <388497@nixpkgs.nixlore.dev>
References: <388497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388497/commits/b077ad8b89045c3fdd41c8e171f7f9ac9e298d7e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/eisa01.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
index 6401ee71ab03..38e6e4f50567 100644
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ b/pkgs/applications/video/mpv/scripts/eisa01.nix
@@ -18,7 +18,12 @@ let
           owner = "Eisa01";
           repo = "mpv-scripts";
           rev = "48d68283cea47ff8e904decc9003b3abc3e2123e";
-          hash = "sha256-95CAKjBRELX2f7oWSHFWJnI0mikAoxhfUphe9k51Qf4=";
+          hash = "sha256-edJfotlC5T8asqPIygR67BEWjP4i54Wx54StLfjpc48=";
+          # avoid downloading screenshots and videos
+          sparseCheckout = [
+            "scripts/"
+            "script-opts/"
+          ];
         };
         passthru.updateScript = unstableGitUpdater { };
 
