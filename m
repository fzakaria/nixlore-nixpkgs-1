From: "nialov" <nikolasovaskainen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytdl-sub: add tests
Date: Sun, 02 Mar 2025 11:22:45 +0000
Message-ID: <386356.patch.6423ba3df4e7@nixpkgs.nixlore.dev>
In-Reply-To: <386356@nixpkgs.nixlore.dev>
References: <386356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386356/commits/6423ba3df4e751ee5c9ff3035d9331036261a031
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdl-sub/package.nix | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yt/ytdl-sub/package.nix b/pkgs/by-name/yt/ytdl-sub/package.nix
index 9f9a61240a0a..14d3eca819df 100644
--- a/pkgs/by-name/yt/ytdl-sub/package.nix
+++ b/pkgs/by-name/yt/ytdl-sub/package.nix
@@ -42,9 +42,34 @@ python3Packages.buildPythonApplication rec {
     "--set YTDL_SUB_FFPROBE_PATH ${lib.getExe' ffmpeg "ffprobe"}"
   ];
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = [ versionCheckHook python3Packages.pytestCheckHook ];
   versionCheckProgramArg = "--version";
 
+  preCheck = ''
+    export YTDL_SUB_FFMPEG_PATH="${lib.getExe' ffmpeg "ffmpeg"}"
+    export YTDL_SUB_FFPROBE_PATH="${lib.getExe' ffmpeg "ffprobe"}"
+  '';
+
+  disabledTests = [
+    "test_cli_dl_command"
+    "TestPrebuiltTvShowCollectionPresets"
+    "TestPrebuiltTVShowPresets"
+    "TestPrebuiltMusicVideoPresets"
+    "test_presets_run"
+    "test_chapters_from_comments"
+    "test_file_convert_custom_args"
+    "test_download_archive_migration"
+    "test_empty_info_json_and_thumb"
+    "test_missing_thumbnail"
+    "test_logger_can_be_cleaned_during_execution"
+  ];
+
+  pytestFlagsArray = [
+    # According to documentation, e2e tests can be flaky:
+    # "This checksum can be inaccurate for end-to-end tests"
+    "--ignore=tests/e2e"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
