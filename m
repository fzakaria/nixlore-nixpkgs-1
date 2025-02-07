From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri.lomiri-thumbnailer: Raise default extraction timeout
Date: Fri, 07 Feb 2025 22:41:19 +0000
Message-ID: <380214.patch.1d3682197005@nixpkgs.nixlore.dev>
In-Reply-To: <380214@nixpkgs.nixlore.dev>
References: <380214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380214/commits/1d3682197005d337628f10a501d945a127aa052c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...001-Raise-default-extraction-timeout.patch | 70 +++++++++++++++++++
 .../services/lomiri-thumbnailer/default.nix   |  4 ++
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-thumbnailer/2001-Raise-default-extraction-timeout.patch

diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/2001-Raise-default-extraction-timeout.patch b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/2001-Raise-default-extraction-timeout.patch
new file mode 100644
index 000000000000..4b5fcd5b063a
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/2001-Raise-default-extraction-timeout.patch
@@ -0,0 +1,70 @@
+From d2f977692f931faaad0972f8d121252ddea27501 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Fri, 7 Feb 2025 19:13:13 +0100
+Subject: [PATCH] data/com.lomiri.Thumbnailer.gschema.xml: Raise
+ extraction-timeout
+
+---
+ data/com.lomiri.Thumbnailer.gschema.xml                       | 2 +-
+ .../liblomiri-thumbnailer-qt_test.cpp                         | 4 ++--
+ tests/settings/settings_test.cpp                              | 4 ++--
+ 3 files changed, 5 insertions(+), 5 deletions(-)
+
+diff --git a/data/com.lomiri.Thumbnailer.gschema.xml b/data/com.lomiri.Thumbnailer.gschema.xml
+index 094f850..9de4ab0 100644
+--- a/data/com.lomiri.Thumbnailer.gschema.xml
++++ b/data/com.lomiri.Thumbnailer.gschema.xml
+@@ -66,7 +66,7 @@
+     </key>
+ 
+     <key type="i" name="extraction-timeout">
+-      <default>10</default>
++      <default>20</default>
+       <summary>Maximum amount of time to wait for an image extraction or download (in seconds)</summary>
+       <description>
+         This parameter sets the amount of time (in seconds) to wait for a remote image download or a thumbnail extraction before giving up.
+diff --git a/tests/liblomiri-thumbnailer-qt/liblomiri-thumbnailer-qt_test.cpp b/tests/liblomiri-thumbnailer-qt/liblomiri-thumbnailer-qt_test.cpp
+index 8fc06cf..278ebbb 100644
+--- a/tests/liblomiri-thumbnailer-qt/liblomiri-thumbnailer-qt_test.cpp
++++ b/tests/liblomiri-thumbnailer-qt/liblomiri-thumbnailer-qt_test.cpp
+@@ -467,13 +467,13 @@ TEST_F(LibThumbnailerTest, request_timeout)
+     }
+ 
+     Thumbnailer thumbnailer(dbus_->connection());
+-    auto reply = thumbnailer.getArtistArt("sleep", "12", QSize(256, 256));
++    auto reply = thumbnailer.getArtistArt("sleep", "22", QSize(256, 256));
+ 
+     reply->waitForFinished();
+ 
+     EXPECT_TRUE(reply->isFinished());
+     EXPECT_EQ("Thumbnailer: RequestImpl::dbusCallFinished(): D-Bus error: Handler::createFinished(): "
+-              "could not get thumbnail for artist: sleep/12 (256,256): TIMEOUT",
++              "could not get thumbnail for artist: sleep/22 (256,256): TIMEOUT",
+               reply->errorMessage());
+     EXPECT_FALSE(reply->isValid());
+ }
+diff --git a/tests/settings/settings_test.cpp b/tests/settings/settings_test.cpp
+index cd5931e..8a9a839 100644
+--- a/tests/settings/settings_test.cpp
++++ b/tests/settings/settings_test.cpp
+@@ -46,7 +46,7 @@ TEST(Settings, defaults_from_schema)
+     EXPECT_EQ(7200, settings.retry_error_max_seconds());
+     EXPECT_EQ(8, settings.max_downloads());
+     EXPECT_EQ(0, settings.max_extractions());
+-    EXPECT_EQ(10, settings.extraction_timeout());
++    EXPECT_EQ(20, settings.extraction_timeout());
+     EXPECT_EQ(10, settings.max_backlog());
+     EXPECT_FALSE(settings.trace_client());
+     EXPECT_EQ(1, settings.log_level());
+@@ -69,7 +69,7 @@ TEST(Settings, missing_schema)
+     EXPECT_EQ(7200, settings.retry_error_max_seconds());
+     EXPECT_EQ(8, settings.max_downloads());
+     EXPECT_EQ(0, settings.max_extractions());
+-    EXPECT_EQ(10, settings.extraction_timeout());
++    EXPECT_EQ(20, settings.extraction_timeout());
+     EXPECT_EQ(10, settings.max_backlog());
+     EXPECT_FALSE(settings.trace_client());
+     EXPECT_EQ(1, settings.log_level());
+-- 
+2.47.1
+
diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
index c6ba7ef33a0b..3f00b43fcbfc 100644
--- a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./1003-doc-liblomiri-thumbnailer-qt-examples-Drop-qt5_use_m.patch
     ./1004-Re-enable-coverge-reporting.patch
     ./1005-Make-GTest-available-to-example-test.patch
+
+    # In aarch64 lomiri-gallery-app VM tests, default 10s timeout for thumbnail extractor is often too tight
+    # Raise to 20s to work around this (too much more will run into D-Bus' call timeout)
+    ./2001-Raise-default-extraction-timeout.patch
   ];
 
   postPatch = ''
