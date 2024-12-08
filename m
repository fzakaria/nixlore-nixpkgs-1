From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python312Packages.google-play-scraper: init at 1.2.7
Date: Sun, 08 Dec 2024 01:58:28 +0000
Message-ID: <363017.patch.803fc43b929e@nixpkgs.nixlore.dev>
In-Reply-To: <363017@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017/commits/803fc43b929ed28ae35a6a718cc70c7f0ca8aa86
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-play-scraper/default.nix           | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-play-scraper/default.nix

diff --git a/pkgs/development/python-modules/google-play-scraper/default.nix b/pkgs/development/python-modules/google-play-scraper/default.nix
new file mode 100644
index 000000000000..f8478696ffaa
--- /dev/null
+++ b/pkgs/development/python-modules/google-play-scraper/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  poetry-core,
+}:
+
+buildPythonPackage {
+  pname = "google-play-scraper";
+  version = "1.2.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JoMingyu";
+    repo = "google-play-scraper";
+    rev = "ce1df6d67e6d8c39826daac2f668808fc025f284";
+    hash = "sha256-6JUizAU0FEw4z5rZfJREAfZn2dBKakXYsCWFXm0iEhs=";
+  };
+
+  build-system = [ poetry-core ];
+
+  # This package has tests, but almost all of them require an
+  # internet connection
+  pythonImportsCheck = [ "google_play_scraper" ];
+
+  meta = {
+    description = "Google-Play-Scraper provides APIs to easily crawl the Google Play Store for Python without any external dependencies!";
+    homepage = "https://github.com/JoMingyu/google-play-scraper/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9e04abda169..e4a9af5b2edd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5603,6 +5603,8 @@ self: super: with self; {
 
   google-photos-library-api = callPackage ../development/python-modules/google-photos-library-api { };
 
+  google-play-scraper = callPackage ../development/python-modules/google-play-scraper { };
+
   googlemaps = callPackage ../development/python-modules/googlemaps { };
 
   google-pasta = callPackage ../development/python-modules/google-pasta { };
