From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/72] wfs-extract: Add --dump-usr-dir flag to skip corrupted wfs header and dump /usr directory (#31)
Date: Tue, 01 Apr 2025 12:37:08 +0000
Message-ID: <395161.patch.1f810265536c@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/1f810265536c4f24d9297718f0d79189f1298dbe
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-extract/src/main.cpp       | 51 ++++++++++++++++++++++++++++++++--
 wfs-file-injector/src/main.cpp |  9 +++++-
 wfs-fuse/src/main.cpp          |  9 +++++-
 wfs-info/src/main.cpp          |  9 +++++-
 wfs-reencryptor/src/main.cpp   |  9 +++++-
 wfslib                         |  2 +-
 6 files changed, 81 insertions(+), 8 deletions(-)

diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 44e1c7143ab0..20cd662ede34 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -89,7 +89,7 @@ std::optional<std::vector<std::byte>> get_key(std::string type,
 
 int main(int argc, char* argv[]) {
   try {
-    bool verbose;
+    bool verbose, dump_usr_dir;
     std::string input_path, output_path, type, dump_path;
     std::optional<std::string> seeprom_path, otp_path;
 
@@ -106,7 +106,8 @@ int main(int argc, char* argv[]) {
       desc.add_options()("output", boost::program_options::value<std::string>(&output_path)->required(),
                          "ouput directory")("dump-path",
                                             boost::program_options::value<std::string>(&dump_path)->default_value("/"),
-                                            "directory to dump (default: \"/\")")("verbose", "verbose output");
+                                            "directory to dump (default: \"/\")")("verbose", "verbose output")(
+          "dump-usr-dir", "skip wfs header and extract the /usr dir (recover from wfs corruptions)");
       boost::program_options::variables_map vm;
       boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
 
@@ -128,6 +129,7 @@ int main(int argc, char* argv[]) {
         seeprom_path = vm["seeprom"].as<std::string>();
 
       verbose = vm.count("verbose");
+      dump_usr_dir = vm.count("dump-usr-dir");
 
       if (type != "usb" && type != "mlc" && type != "plain")
         throw boost::program_options::error("Invalid input type (valid types: usb/mlc/plain)");
@@ -144,9 +146,52 @@ int main(int argc, char* argv[]) {
 
     auto key = get_key(type, otp_path, seeprom_path);
     auto device = std::make_shared<FileDevice>(input_path, 9);
-    Wfs::DetectDeviceSectorSizeAndCount(device, key);
     dump_path = std::filesystem::path(dump_path).generic_string();
     boost::trim_if(dump_path, boost::is_any_of("/"));
+
+    // Recovery mode
+    if (dump_usr_dir) {
+      auto wfs_with_usr_dir = Recovery::OpenUsrDirectoryWithoutWfsHeader(device, key);
+      if (!wfs_with_usr_dir.has_value()) {
+        if (wfs_with_usr_dir.error() == WfsError::kInvalidWfsVersion) {
+          std::cerr
+              << "Error: Didn't find directory at the expected location, either the /usr dir is also corrupted or "
+                 "the keys are wrong";
+        } else {
+          throw WfsException(wfs_with_usr_dir.error());
+        }
+        return 1;
+      }
+      // Adjust the dump path, as our dir is /usr
+      if (!dump_path.empty()) {
+        if (dump_path == "usr") {
+          dump_path = "";
+        } else if (dump_path.starts_with("usr/")) {
+          dump_path = dump_path.substr(4);
+        } else {
+          std::cerr << "Error: can only dump the /usr directory in this mode";
+          return 1;
+        }
+      }
+      auto dir = (*wfs_with_usr_dir)->GetDirectory(dump_path);
+      if (!dir) {
+        std::cerr << "Error: Didn't find directory /usr/" << dump_path << " in wfs" << std::endl;
+        return 1;
+      }
+      dumpdir(std::filesystem::path(output_path), dir, "usr/" + dump_path, verbose);
+      std::cout << "Done!" << std::endl;
+      return 0;
+    }
+
+    // Regular mode
+    auto detection_result = Recovery::DetectDeviceParams(device, key);
+    if (detection_result.has_value()) {
+      if (*detection_result == WfsError::kInvalidWfsVersion)
+        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+      else
+        throw WfsException(*detection_result);
+      return 1;
+    }
     auto dir = Wfs(device, key).GetDirectory(dump_path);
     if (!dir) {
       std::cerr << "Error: Didn't find directory " << dump_path << " in wfs" << std::endl;
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index d29764316aa4..2ec125187fac 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -106,7 +106,14 @@ int main(int argc, char* argv[]) {
     input_file.seekg(0, std::ios::beg);
 
     auto device = std::make_shared<FileDevice>(input_path, 9, 0, false);
-    Wfs::DetectDeviceSectorSizeAndCount(device, key);
+    auto detection_result = Recovery::DetectDeviceParams(device, key);
+    if (detection_result.has_value()) {
+      if (*detection_result == WfsError::kInvalidWfsVersion)
+        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+      else
+        throw WfsException(*detection_result);
+      return 1;
+    }
     auto file = Wfs(device, key).GetFile(inject_path);
     if (!file) {
       std::cerr << "Error: Didn't find file " << inject_path << " in wfs" << std::endl;
diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index 5dbd4410459b..95d016c635c6 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -224,7 +224,14 @@ int main(int argc, char* argv[]) {
   try {
     auto key = get_key(param.type, otp_path, seeprom_path);
     auto device = std::make_shared<FileDevice>(param.file, 9);
-    Wfs::DetectDeviceSectorSizeAndCount(device, key);
+    auto detection_result = Recovery::DetectDeviceParams(device, key);
+    if (detection_result.has_value()) {
+      if (*detection_result == WfsError::kInvalidWfsVersion)
+        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+      else
+        throw WfsException(*detection_result);
+      return 1;
+    }
     wfs.reset(new Wfs(device, key));
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index b3bf979bf86c..24976a9ece3f 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -164,7 +164,14 @@ int main(int argc, char* argv[]) {
 
     auto key = get_key(type, otp_path, seeprom_path);
     auto device = std::make_shared<FileDevice>(input_path, 9);
-    Wfs::DetectDeviceSectorSizeAndCount(device, key);
+    auto detection_result = Recovery::DetectDeviceParams(device, key);
+    if (detection_result.has_value()) {
+      if (*detection_result == WfsError::kInvalidWfsVersion)
+        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+      else
+        throw WfsException(*detection_result);
+      return 1;
+    }
     std::cout << "Allocator state:" << std::endl;
     dumpdir(0, throw_if_error(Wfs(device, key).GetRootArea()->GetRootDirectory()), {});
     std::cout << "Done!" << std::endl;
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 3698bb4236c8..ee546bc69147 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -236,7 +236,14 @@ int main(int argc, char* argv[]) {
     auto output_key = get_key(output_type, output_otp_path, output_seeprom_path);
 
     auto input_device = std::make_shared<FileDevice>(input_path, 9, 0, !!output_path);
-    Wfs::DetectDeviceSectorSizeAndCount(input_device, input_key);
+    auto detection_result = Recovery::DetectDeviceParams(input_device, input_key);
+    if (detection_result.has_value()) {
+      if (*detection_result == WfsError::kInvalidWfsVersion)
+        std::cerr << "Error: Incorrect WFS version, possible wrong keys";
+      else
+        throw WfsException(*detection_result);
+      return 1;
+    }
 
     auto output_device = output_path ? std::make_shared<FileDevice>(*output_path, input_device->Log2SectorSize(),
                                                                     input_device->SectorsCount(),
diff --git a/wfslib b/wfslib
index 12c50e9d2b47..e7ffec2154b6 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit 12c50e9d2b47ddde2febba02e630cb1a2cb153cb
+Subproject commit e7ffec2154b61459ae0fde5a5581186d6ae1ab17
