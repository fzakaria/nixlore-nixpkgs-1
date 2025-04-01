From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/72] verbos => verbose
Date: Tue, 01 Apr 2025 12:36:29 +0000
Message-ID: <395161.patch.7a0856207a56@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/7a0856207a56cac51d13802a3b64c1d7faac3691
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                |  4 ++--
 wfs-extract/src/main.cpp | 12 ++++++------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/README.md b/README.md
index 33429a288b64..37a9cd181e6b 100644
--- a/README.md
+++ b/README.md
@@ -11,7 +11,7 @@ WFS (WiiU File System) Tools based on [wfslib](https://github.com/koolkdev/wfsli
 wfs-extract --help
 ```
 ```
-Usage: wfs-extract --input <input file> --output <output directory> --otp <opt path> [--seeprom <seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbos]
+Usage: wfs-extract --input <input file> --output <output directory> --otp <opt path> [--seeprom <seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbose]
 Allowed options:
   --help                produce help message
   --input arg           input file
@@ -21,7 +21,7 @@ Allowed options:
   --dump-path arg (=/)  directory to dump (default: "/")
   --mlc                 device is mlc (default: device is usb)
   --usb                 device is usb
-  --verbos              verbos output
+  --verbose              verbose output
 ```
 
 ### wfs-file-injector
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 6eb0640f16d0..53e96d43453b 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -18,7 +18,7 @@
 void dumpdir(const boost::filesystem::path& target,
              const std::shared_ptr<Directory>& dir,
              const boost::filesystem::path& path,
-             bool verbos) {
+             bool verbose) {
   if (!boost::filesystem::exists(target / path)) {
     if (!boost::filesystem::create_directories(target / path)) {
       std::cerr << "Error: Failed to create directory " << (target / path) << std::endl;
@@ -28,10 +28,10 @@ void dumpdir(const boost::filesystem::path& target,
   try {
     for (auto item : *dir) {
       boost::filesystem::path npath = path / item->GetRealName();
-      if (verbos)
+      if (verbose)
         std::cout << "Dumping " << npath << std::endl;
       if (item->IsDirectory())
-        dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbos);
+        dumpdir(target, std::dynamic_pointer_cast<Directory>(item), npath, verbose);
       else if (item->IsFile()) {
         auto file = std::dynamic_pointer_cast<File>(item);
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
@@ -67,7 +67,7 @@ int main(int argc, char* argv[]) {
         "seeprom", boost::program_options::value<std::string>(), "seeprom file (required if usb)")(
         "dump-path", boost::program_options::value<std::string>(&wfs_path)->default_value("/"),
         "directory to dump (default: \"/\")")("mlc", "device is mlc (default: device is usb)")("usb", "device is usb")(
-        "verbos", "verbos output");
+        "verbose", "verbose output");
 
     boost::program_options::variables_map vm;
     boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
@@ -96,7 +96,7 @@ int main(int argc, char* argv[]) {
     }
     if (vm.count("help") || bad) {
       std::cout << "Usage: wfs-extract --input <input file> --output <output directory> --otp <opt path> [--seeprom "
-                   "<seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbos]"
+                   "<seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbose]"
                 << std::endl;
       std::cout << desc << "\n";
       return 1;
@@ -135,7 +135,7 @@ int main(int argc, char* argv[]) {
     }
     std::cout << "Dumping..." << std::endl;
     dumpdir(boost::filesystem::path(vm["output"].as<std::string>()), dir, boost::filesystem::path(""),
-            !!vm.count("verbos"));
+            !!vm.count("verbose"));
     std::cout << "Done!" << std::endl;
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
