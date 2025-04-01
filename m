From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/72] Fix wfs-fuse without specifying `--type` (again) (#42)
Date: Tue, 01 Apr 2025 12:37:21 +0000
Message-ID: <395161.patch.f5b6ff54c079@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/f5b6ff54c079fd03094d5146569178e45a3d805a
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #39
---
 wfs-fuse/src/main.cpp | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index 16f646e957f7..e484c2cad1d7 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -182,6 +182,7 @@ std::optional<std::vector<std::byte>> get_key(std::string type,
 int main(int argc, char* argv[]) {
   struct fuse_args args = FUSE_ARGS_INIT(argc, argv);
   struct wfs_param param = {NULL, NULL, NULL, NULL, 0};
+  std::string type;
   bool is_usb, is_mlc, is_plain;
   std::optional<std::string> otp_path, seeprom_path;
 
@@ -198,9 +199,10 @@ int main(int argc, char* argv[]) {
     return 0;
   }
 
-  is_usb = !param.type || !strcmp(param.type, "usb");
-  is_mlc = param.type && !strcmp(param.type, "mlc");
-  is_plain = param.type && !strcmp(param.type, "plain");
+  type = param.type ? param.type : "usb";
+  is_usb = type == "usb";
+  is_mlc = type == "mlc";
+  is_plain = type == "plain";
   if (!is_usb && !is_mlc && !is_plain) {
     fprintf(stderr, "Unsupported type (--type=usb/mlc/plain)\n");
     return 1;
@@ -219,7 +221,7 @@ int main(int argc, char* argv[]) {
     seeprom_path = param.seeprom;
 
   try {
-    auto key = get_key(param.type, otp_path, seeprom_path);
+    auto key = get_key(type, otp_path, seeprom_path);
     auto device = std::make_shared<FileDevice>(param.file, 9);
     auto detection_result = Recovery::DetectDeviceParams(device, key);
     if (detection_result.has_value()) {
