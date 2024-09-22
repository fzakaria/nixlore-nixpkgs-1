From: "claes" <claes@holmerson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatpak: Don't propagate /etc/zoneinfo into sandbox
Date: Sun, 22 Sep 2024 11:49:40 +0000
Message-ID: <343704.patch.a9dcd648d59c@nixpkgs.nixlore.dev>
In-Reply-To: <343704@nixpkgs.nixlore.dev>
References: <343704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343704/commits/a9dcd648d59cc85d2cb1db4f694f48e2629d1213
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/unset-env-vars.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flatpak/unset-env-vars.patch b/pkgs/by-name/fl/flatpak/unset-env-vars.patch
index 0235022bbf56..ac0b95f18849 100644
--- a/pkgs/by-name/fl/flatpak/unset-env-vars.patch
+++ b/pkgs/by-name/fl/flatpak/unset-env-vars.patch
@@ -1,12 +1,12 @@
-diff --git a/common/flatpak-run.c b/common/flatpak-run.c
 index e3f031d4..ed131c0b 100644
 --- a/common/flatpak-run.c
 +++ b/common/flatpak-run.c
-@@ -571,6 +571,7 @@ static const ExportData default_exports[] = {
+@@ -571,6 +571,8 @@ static const ExportData default_exports[] = {
    {"XKB_CONFIG_ROOT", NULL},
    {"GIO_EXTRA_MODULES", NULL},
    {"GDK_BACKEND", NULL},
 +  {"GDK_PIXBUF_MODULE_FILE", NULL},
++  {"TZDIR", NULL},
    {"VK_ADD_DRIVER_FILES", NULL},
    {"VK_ADD_LAYER_PATH", NULL},
    {"VK_DRIVER_FILES", NULL},
