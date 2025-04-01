From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/72] Refactor command line (#30)
Date: Tue, 01 Apr 2025 12:37:05 +0000
Message-ID: <395161.patch.b137f80d336b@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/b137f80d336b2646fe8d4e56321b2f5f5084e312
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add --type instead --mlc and --usb
add option for plain type
---
 README.md                      |  83 ++++++++-------
 wfs-extract/src/main.cpp       | 141 ++++++++++++++------------
 wfs-file-injector/src/main.cpp | 145 +++++++++++++-------------
 wfs-fuse/src/main.cpp          |  97 +++++++++---------
 wfs-info/src/main.cpp          | 121 +++++++++++-----------
 wfs-reencryptor/src/main.cpp   | 180 ++++++++++++++++++---------------
 wfslib                         |   2 +-
 7 files changed, 406 insertions(+), 363 deletions(-)

diff --git a/README.md b/README.md
index 9cdebaca4544..c14170bc302e 100644
--- a/README.md
+++ b/README.md
@@ -13,49 +13,38 @@ WFS (WiiU File System) Tools based on [wfslib](https://github.com/koolkdev/wfsli
 wfs-extract --help
 ```
 ```
-Usage: wfs-extract --input <input file> --output <output directory> --otp <opt path> [--seeprom <seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbose]
-Allowed options:
+usage: wfs-extract --input <input file> [--type <type>]
+                   [--otp <path> [--seeprom <path>]]
+                   [--dump-path <directory to dump>] [--verbose]
+
+options:
   --help                produce help message
   --input arg           input file
+  --type arg (=usb)     file type (usb/mlc/plain)
+  --otp arg             otp file (for usb/mlc types)
+  --seeprom arg         seeprom file (for usb type)
   --output arg          ouput directory
-  --otp arg             otp file
-  --seeprom arg         seeprom file (required if usb)
   --dump-path arg (=/)  directory to dump (default: "/")
-  --mlc                 device is mlc (default: device is usb)
-  --usb                 device is usb
   --verbose             verbose output
 ```
 
-### wfs-file-injector
-Change the content of files in wfs image. The injected file size must be smaller than the allocated size on the disk.
-**WARNING: May corrupt the file system, Use at your own risk. Make sure to backup the wfs image.**
-```
-Usage: wfs-file-injector --image <wfs image> --inject-file <file to inject> --inject-path <file path in wfs> --otp <opt path> [--seeprom <seeprom path>] [--mlc] [--usb]
-Allowed options:
-  --help                produce help message
-  --image arg           wfs image file
-  --inject-file arg     file to inject
-  --inject-path arg     wfs file path to replace
-  --otp arg             otp file
-  --seeprom arg         seeprom file (required if usb)
-  --mlc                 device is mlc (default: device is usb)
-  --usb                 device is usb
-```
-
 ### wfs-reencryptor
 A tool reencrypt a disk with a new key.
 ```
-Usage: wfs-reencryptor --input <input file> [--output <output file>] --input-otp <input otp path> --output-otp <output otp path> [--input-seeprom <input seeprom path> --output-seeprom <outpu seeprom path>] [--mlc] [--usb]
-Allowed options:
-  --help                produce help message
-  --input arg           input file
-  --output arg          output file (if not specified, reencrypt the input file)
-  --input-otp arg       input otp file
-  --input-seeprom arg   input seeprom file (required if usb)
-  --output-otp arg      output otp file
-  --output-seeprom arg  output seeprom file (required if usb)
-  --mlc                 device is mlc (default: device is usb)
-  --usb                 device is usb
+usage: wfs-reencryptor --input <input file> [--output <output file>]
+                       [--input-type <type>] [--input-otp <path> [--input-seeprom <path>]]
+                       [--output-type <type>] [--output-otp <path> [--output-seeprom <path>]]
+
+options:
+  --help                  produce help message
+  --input arg             input file
+  --input-type arg (=usb) input file type (usb/mlc/plain)
+  --input-otp arg         input otp file (for usb/mlc types)
+  --input-seeprom arg     input seeprom file (for usb type)
+  --output arg            output file (default: reencrypt the input file)
+  --output-type arg       output file type (default: same as input)
+  --output-otp arg        output otp file (for usb/mlc types)
+  --output-seeprom arg    output seeprom file (for usb type)
 ```
 
 ### wfs-fuse (Linux/MacOS only)
@@ -63,26 +52,42 @@ Allowed options:
 wfs-fuse --help
 ```
 ```
-usage: wfs-fuse <device_file> <mountpoint> --otp <otp_path> [--seeprom <seeprom_path>] [--usb] [--mlc] [fuse options]
+usage: wfs-fuse <device_file> <mountpoint> [--type <file type>] [--otp <otp_path> [--seeprom <seeprom_path>]] [fuse options]
 
 options:
     --help|-h              print this help message
-    --otp <path>           otp file
-    --seeprom <path>       seeprom file (required if usb)
-    --usb                  device is usb (default)
-    --mlc                  device is mlc
+    --type [usb/mlc/plain] type of device
+    --otp <path>           otp file (for mlc and usb modes)
+    --seeprom <path>       seeprom file (for usb mode)
     -d   -o debug          enable debug output (implies -f)
     -o default_permissions check access permission instead the operation system
     -o allow_other         allow access to the mount for all users
     -f                     foreground operation
     -s                     disable multi-threaded operation
+```
 
+### wfs-file-injector
+Change the content of files in wfs image. The injected file size must be smaller than the allocated size on the disk.
+**WARNING: May corrupt the file system, Use at your own risk. Make sure to backup the wfs image.**
+```
+usage: wfs-file-injector --image <wfs image> [--type <type>]
+                         [--otp <path> [--seeprom <path>]]
+                         --inject-file <file to inject> --inject-path <file path in wfs>
+
+options:
+  --help                produce help message
+  --image arg           wfs image file
+  --type arg (=usb)     file type (usb/mlc/plain)
+  --otp arg             otp file (for usb/mlc types)
+  --seeprom arg         seeprom file (for usb type)
+  --inject-file arg     file to inject
+  --inject-path arg     wfs file path to replace
 ```
 
 ### Example
 #### Dump mlc from backup
 ```
-wfs-extract --input mlc.full.img --output dump_dir --otp otp.bin --mlc
+wfs-extract --input mlc.full.img --output dump_dir --type mlc --otp otp.bin
 ```
 
 #### Dump USB device under Windows
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 621da39c4b17..44e1c7143ab0 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -66,87 +66,94 @@ void dumpdir(const std::filesystem::path& target,
   }
 }
 
+std::optional<std::vector<std::byte>> get_key(std::string type,
+                                              std::optional<std::string> otp_path,
+                                              std::optional<std::string> seeprom_path) {
+  if (type == "mlc") {
+    if (!otp_path)
+      throw std::runtime_error("missing otp");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    return otp->GetMLCKey();
+  } else if (type == "usb") {
+    if (!otp_path || !seeprom_path)
+      throw std::runtime_error("missing seeprom");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    std::unique_ptr<SEEPROM> seeprom(SEEPROM::LoadFromFile(*seeprom_path));
+    return seeprom->GetUSBKey(*otp);
+  } else if (type == "plain") {
+    return std::nullopt;
+  } else {
+    throw std::runtime_error("unexpected type");
+  }
+}
+
 int main(int argc, char* argv[]) {
   try {
-    boost::program_options::options_description desc("Allowed options");
-    std::string wfs_path;
-    desc.add_options()("help", "produce help message")("input", boost::program_options::value<std::string>(),
-                                                       "input file")(
-        "output", boost::program_options::value<std::string>(), "ouput directory")(
-        "otp", boost::program_options::value<std::string>(), "otp file")(
-        "seeprom", boost::program_options::value<std::string>(), "seeprom file (required if usb)")(
-        "dump-path", boost::program_options::value<std::string>(&wfs_path)->default_value("/"),
-        "directory to dump (default: \"/\")")("mlc", "device is mlc (default: device is usb)")("usb", "device is usb")(
-        "verbose", "verbose output");
-
-    boost::program_options::variables_map vm;
-    boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
-    boost::program_options::notify(vm);
-
-    bool bad = false;
-    if (!vm.count("input")) {
-      std::cerr << "Missing input file (--input)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("output")) {
-      std::cerr << "Missing output directory (--output)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("otp")) {
-      std::cerr << "Missing otp file (--otp)" << std::endl;
-      bad = true;
-    }
-    if ((!vm.count("seeprom") && !vm.count("mlc"))) {
-      std::cerr << "Missing seeprom file (--seeprom)" << std::endl;
-      bad = true;
-    }
-    if (vm.count("mlc") + vm.count("usb") > 1) {
-      std::cerr << "Can't specify both --mlc and --usb" << std::endl;
-      bad = true;
-    }
-    if (vm.count("help") || bad) {
-      std::cout << "Usage: wfs-extract --input <input file> --output <output directory> --otp <opt path> [--seeprom "
-                   "<seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbose]"
-                << std::endl;
-      std::cout << desc << "\n";
-      return 1;
-    }
+    bool verbose;
+    std::string input_path, output_path, type, dump_path;
+    std::optional<std::string> seeprom_path, otp_path;
 
-    std::vector<std::byte> key;
-    std::unique_ptr<OTP> otp;
-    // open otp
     try {
-      otp.reset(OTP::LoadFromFile(vm["otp"].as<std::string>()));
-    } catch (std::exception& e) {
-      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
-      return 1;
-    }
+      boost::program_options::options_description desc("options");
+      desc.add_options()("help", "produce help message");
+
+      desc.add_options()("input", boost::program_options::value<std::string>(&input_path)->required(), "input file")(
+          "type", boost::program_options::value<std::string>(&type)->default_value("usb")->required(),
+          "file type (usb/mlc/plain)")("otp", boost::program_options::value<std::string>(),
+                                       "otp file (for usb/mlc types)")(
+          "seeprom", boost::program_options::value<std::string>(), "seeprom file (for usb type)");
+
+      desc.add_options()("output", boost::program_options::value<std::string>(&output_path)->required(),
+                         "ouput directory")("dump-path",
+                                            boost::program_options::value<std::string>(&dump_path)->default_value("/"),
+                                            "directory to dump (default: \"/\")")("verbose", "verbose output");
+      boost::program_options::variables_map vm;
+      boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
 
-    if (vm.count("mlc")) {
-      // mlc
-      key = otp->GetMLCKey();
-    } else {
-      // usb
-      std::unique_ptr<SEEPROM> seeprom;
-      try {
-        seeprom.reset(SEEPROM::LoadFromFile(vm["seeprom"].as<std::string>()));
-      } catch (std::exception& e) {
-        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
-        return 1;
+      if (vm.count("help")) {
+        std::cout << "usage: wfs-extract --input <input file> [--type <type>]" << std::endl
+                  << "                   [--otp <path> [--seeprom <path>]]" << std::endl
+                  << "                   [--dump-path <directory to dump>] [--verbose]" << std::endl
+                  << std::endl;
+        std::cout << desc << std::endl;
+        return 0;
       }
-      key = seeprom->GetUSBKey(*otp);
+
+      boost::program_options::notify(vm);
+
+      // Fill arguments
+      if (vm.count("otp"))
+        otp_path = vm["otp"].as<std::string>();
+      if (vm.count("seeprom"))
+        seeprom_path = vm["seeprom"].as<std::string>();
+
+      verbose = vm.count("verbose");
+
+      if (type != "usb" && type != "mlc" && type != "plain")
+        throw boost::program_options::error("Invalid input type (valid types: usb/mlc/plain)");
+      if (type != "plain" && !otp_path)
+        throw boost::program_options::error("Missing --otp");
+      if (type == "usb" && !seeprom_path)
+        throw boost::program_options::error("Missing --seeprom");
+
+    } catch (const boost::program_options::error& e) {
+      std::cerr << "Error: " << e.what() << std::endl;
+      std::cerr << "Use --help to display program options" << std::endl;
+      return 1;
     }
-    auto device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9);
+
+    auto key = get_key(type, otp_path, seeprom_path);
+    auto device = std::make_shared<FileDevice>(input_path, 9);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
-    auto dump_path = std::filesystem::path(vm["dump-path"].as<std::string>()).generic_string();
+    dump_path = std::filesystem::path(dump_path).generic_string();
     boost::trim_if(dump_path, boost::is_any_of("/"));
     auto dir = Wfs(device, key).GetDirectory(dump_path);
     if (!dir) {
-      std::cerr << "Error: Didn't find directory " << vm["dump-path"].as<std::string>() << " in wfs" << std::endl;
+      std::cerr << "Error: Didn't find directory " << dump_path << " in wfs" << std::endl;
       return 1;
     }
     std::cout << "Dumping..." << std::endl;
-    dumpdir(std::filesystem::path(vm["output"].as<std::string>()), dir, dump_path, !!vm.count("verbose"));
+    dumpdir(std::filesystem::path(output_path), dir, dump_path, verbose);
     std::cout << "Done!" << std::endl;
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index fb7c46ddf8f2..d29764316aa4 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -14,80 +14,85 @@
 
 #include <wfslib/wfslib.h>
 
+std::optional<std::vector<std::byte>> get_key(std::string type,
+                                              std::optional<std::string> otp_path,
+                                              std::optional<std::string> seeprom_path) {
+  if (type == "mlc") {
+    if (!otp_path)
+      throw std::runtime_error("missing otp");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    return otp->GetMLCKey();
+  } else if (type == "usb") {
+    if (!otp_path || !seeprom_path)
+      throw std::runtime_error("missing seeprom");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    std::unique_ptr<SEEPROM> seeprom(SEEPROM::LoadFromFile(*seeprom_path));
+    return seeprom->GetUSBKey(*otp);
+  } else if (type == "plain") {
+    return std::nullopt;
+  } else {
+    throw std::runtime_error("unexpected type");
+  }
+}
+
 int main(int argc, char* argv[]) {
   try {
-    boost::program_options::options_description desc("Allowed options");
-    std::string wfs_path;
-    desc.add_options()("help", "produce help message")("image", boost::program_options::value<std::string>(),
-                                                       "wfs image file")(
-        "inject-file", boost::program_options::value<std::string>(), "file to inject")(
-        "inject-path", boost::program_options::value<std::string>(), "wfs file path to replace")(
-        "otp", boost::program_options::value<std::string>(), "otp file")(
-        "seeprom", boost::program_options::value<std::string>(), "seeprom file (required if usb)")(
-        "mlc", "device is mlc (default: device is usb)")("usb", "device is usb");
-
-    boost::program_options::variables_map vm;
-    boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
-    boost::program_options::notify(vm);
-
-    bool bad = false;
-    if (!vm.count("image")) {
-      std::cerr << "Missing wfs image file (--image)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("inject-file")) {
-      std::cerr << "Missing file to inject (--inject-file)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("inject-path")) {
-      std::cerr << "Missing wfs file path (--inject-path)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("otp")) {
-      std::cerr << "Missing otp file (--otp)" << std::endl;
-      bad = true;
-    }
-    if ((!vm.count("seeprom") && !vm.count("mlc"))) {
-      std::cerr << "Missing seeprom file (--seeprom)" << std::endl;
-      bad = true;
-    }
-    if (vm.count("mlc") + vm.count("usb") > 1) {
-      std::cerr << "Can't specify both --mlc and --usb" << std::endl;
-      bad = true;
-    }
-    if (vm.count("help") || bad) {
-      std::cout << "Usage: wfs-file-injector --image <wfs image> --inject-file <file to inject> --inject-path <file "
-                   "path in wfs> --otp <opt path> [--seeprom <seeprom path>] [--mlc] [--usb]"
-                << std::endl;
-      std::cout << desc << "\n";
-      return 1;
-    }
+    std::string input_path, type, inject_file, inject_path;
+    std::optional<std::string> seeprom_path, otp_path;
 
-    std::vector<std::byte> key;
-    std::unique_ptr<OTP> otp;
-    // open otp
     try {
-      otp.reset(OTP::LoadFromFile(vm["otp"].as<std::string>()));
-    } catch (std::exception& e) {
-      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
-      return 1;
-    }
+      boost::program_options::options_description desc("options");
+      desc.add_options()("help", "produce help message");
 
-    if (vm.count("mlc")) {
-      // mlc
-      key = otp->GetMLCKey();
-    } else {
-      // usb
-      std::unique_ptr<SEEPROM> seeprom;
-      try {
-        seeprom.reset(SEEPROM::LoadFromFile(vm["seeprom"].as<std::string>()));
-      } catch (std::exception& e) {
-        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
-        return 1;
+      desc.add_options()("image", boost::program_options::value<std::string>(&input_path)->required(),
+                         "wfs image file")(
+          "type", boost::program_options::value<std::string>(&type)->default_value("usb")->required(),
+          "file type (usb/mlc/plain)")("otp", boost::program_options::value<std::string>(),
+                                       "otp file (for usb/mlc types)")(
+          "seeprom", boost::program_options::value<std::string>(), "seeprom file (for usb type)");
+
+      desc.add_options()("inject-file", boost::program_options::value<std::string>(&inject_file)->required(),
+                         "file to inject")("inject-path",
+                                           boost::program_options::value<std::string>(&inject_path)->required(),
+                                           "wfs file path to replace");
+
+      boost::program_options::variables_map vm;
+      boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
+
+      if (vm.count("help")) {
+        std::cout << "usage: wfs-file-injector --image <wfs image> [--type <type>]" << std::endl
+                  << "                         [--otp <path> [--seeprom <path>]]" << std::endl
+                  << "                         --inject-file <file to inject> --inject-path <file path in wfs>"
+                  << std::endl
+                  << std::endl;
+        std::cout << desc << std::endl;
+        return 0;
       }
-      key = seeprom->GetUSBKey(*otp);
+
+      boost::program_options::notify(vm);
+
+      // Fill arguments
+      if (vm.count("otp"))
+        otp_path = vm["otp"].as<std::string>();
+      if (vm.count("seeprom"))
+        seeprom_path = vm["seeprom"].as<std::string>();
+
+      if (type != "usb" && type != "mlc" && type != "plain")
+        throw boost::program_options::error("Invalid input type (valid types: usb/mlc/plain)");
+      if (type != "plain" && !otp_path)
+        throw boost::program_options::error("Missing --otp");
+      if (type == "usb" && !seeprom_path)
+        throw boost::program_options::error("Missing --seeprom");
+
+    } catch (const boost::program_options::error& e) {
+      std::cerr << "Error: " << e.what() << std::endl;
+      std::cerr << "Use --help to display program options" << std::endl;
+      return 1;
     }
-    std::ifstream input_file(vm["inject-file"].as<std::string>(), std::ios::binary | std::ios::in);
+
+    auto key = get_key(type, otp_path, seeprom_path);
+
+    std::ifstream input_file(inject_file, std::ios::binary | std::ios::in);
     if (input_file.fail()) {
       std::cerr << "Failed to open file to inject" << std::endl;
       return 1;
@@ -100,11 +105,11 @@ int main(int argc, char* argv[]) {
     size_t file_size = static_cast<size_t>(input_file.tellg());
     input_file.seekg(0, std::ios::beg);
 
-    auto device = std::make_shared<FileDevice>(vm["image"].as<std::string>(), 9, 0, false);
+    auto device = std::make_shared<FileDevice>(input_path, 9, 0, false);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
-    auto file = Wfs(device, key).GetFile(vm["inject-path"].as<std::string>());
+    auto file = Wfs(device, key).GetFile(inject_path);
     if (!file) {
-      std::cerr << "Error: Didn't find file " << vm["inject-path"].as<std::string>() << " in wfs" << std::endl;
+      std::cerr << "Error: Didn't find file " << inject_path << " in wfs" << std::endl;
       return 1;
     }
     if (file_size > file->SizeOnDisk()) {
diff --git a/wfs-fuse/src/main.cpp b/wfs-fuse/src/main.cpp
index ab549ad65576..5dbd4410459b 100644
--- a/wfs-fuse/src/main.cpp
+++ b/wfs-fuse/src/main.cpp
@@ -105,15 +105,14 @@ int wfs_readlink(const char* path, [[maybe_unused]] char* buf, [[maybe_unused]]
 }
 
 static const char* usage =
-    "usage: wfs-fuse <device_file> <mountpoint> --otp <otp_path> [--seeprom <seeprom_path>] [--usb] [--mlc] [fuse "
-    "options]\n"
+    "usage: wfs-fuse <device_file> <mountpoint> [--type <file type>] [--otp <otp_path> [--seeprom <seeprom_path>]] "
+    "[fuse options]\n"
     "\n"
     "options:\n"
     "    --help|-h              print this help message\n"
-    "    --otp <path>           otp file\n"
-    "    --seeprom <path>       seeprom file (required if usb)\n"
-    "    --usb                  device is usb (default)\n"
-    "    --mlc                  device is mlc\n"
+    "    --type [usb/mlc/plain] type of device\n"
+    "    --otp <path>           otp file (for mlc and usb modes)\n"
+    "    --seeprom <path>       seeprom file (for usb mode)\n"
     "    -d   -o debug          enable debug output (implies -f)\n"
     "    -o default_permissions check access permission instead the operation system\n"
     "    -o allow_other         allow access to the mount for all users\n"
@@ -123,23 +122,18 @@ static const char* usage =
 
 struct wfs_param {
   char* file;
+  char* type;
   char* otp;
   char* seeprom;
-  int is_usb;
-  int is_mlc;
   int is_help;
 };
 
 #define WFS_OPT(t, p) \
   { t, offsetof(struct wfs_param, p), 1 }
 
-static const struct fuse_opt wfs_opts[] = {WFS_OPT("--otp %s", otp),
-                                           WFS_OPT("--seeprom %s", seeprom),
-                                           WFS_OPT("--usb", is_usb),
-                                           WFS_OPT("--mlc", is_mlc),
-                                           FUSE_OPT_KEY("-h", 0),
-                                           FUSE_OPT_KEY("--help", 0),
-                                           FUSE_OPT_END};
+static const struct fuse_opt wfs_opts[] = {WFS_OPT("--type %s", type),       WFS_OPT("--otp %s", otp),
+                                           WFS_OPT("--seeprom %s", seeprom), FUSE_OPT_KEY("-h", 0),
+                                           FUSE_OPT_KEY("--help", 0),        FUSE_OPT_END};
 
 static int wfs_process_arg(void* data, const char* arg, int key, struct fuse_args* outargs) {
   struct wfs_param* param = static_cast<wfs_param*>(data);
@@ -164,9 +158,32 @@ static int wfs_process_arg(void* data, const char* arg, int key, struct fuse_arg
   }
 }
 
+std::optional<std::vector<std::byte>> get_key(std::string type,
+                                              std::optional<std::string> otp_path,
+                                              std::optional<std::string> seeprom_path) {
+  if (type == "mlc") {
+    if (!otp_path)
+      throw std::runtime_error("missing otp");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    return otp->GetMLCKey();
+  } else if (type == "usb") {
+    if (!otp_path || !seeprom_path)
+      throw std::runtime_error("missing seeprom");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    std::unique_ptr<SEEPROM> seeprom(SEEPROM::LoadFromFile(*seeprom_path));
+    return seeprom->GetUSBKey(*otp);
+  } else if (type == "plain") {
+    return std::nullopt;
+  } else {
+    throw std::runtime_error("unexpected type");
+  }
+}
+
 int main(int argc, char* argv[]) {
   struct fuse_args args = FUSE_ARGS_INIT(argc, argv);
-  struct wfs_param param = {NULL, NULL, NULL, 0, 0, 0};
+  struct wfs_param param = {NULL, NULL, NULL, NULL, 0};
+  bool is_usb, is_mlc, is_plain;
+  std::optional<std::string> otp_path, seeprom_path;
 
   if (argc < 3) {
     fprintf(stderr, "%s", usage);
@@ -180,44 +197,32 @@ int main(int argc, char* argv[]) {
   if (param.is_help) {
     return 0;
   }
-  if (!param.otp) {
-    printf("Missing otp file (--otp)\n");
+  if (!param.type) {
+    printf("Missing type (--otp)\n");
     return 1;
   }
-  if (!param.is_mlc && !param.seeprom) {
-    printf("Missing seeprom file (--seeprom)\n");
+  is_usb = !param.type || !strcmp(param.type, "usb");
+  is_mlc = param.type && !strcmp(param.type, "mlc");
+  is_plain = param.type && !strcmp(param.type, "plain");
+  if (!is_usb && !is_mlc && !is_plain) {
+    printf("Unsupported type (--type=usb/mlc/plain)\n");
     return 1;
   }
-  if (param.is_usb && param.is_mlc) {
-    printf("Can't specify both --mlc and --usb\n");
+  if ((is_mlc || is_usb) && !param.otp) {
+    printf("Missing otp file (--otp)\n");
+    return 1;
+  }
+  if (is_usb && !param.seeprom) {
+    printf("Missing seeprom file (--seeprom)\n");
     return 1;
   }
+  if (param.otp)
+    otp_path = param.otp;
+  if (param.seeprom)
+    seeprom_path = param.seeprom;
 
   try {
-    std::vector<std::byte> key;
-    std::unique_ptr<OTP> otp;
-    // open otp
-    try {
-      otp.reset(OTP::LoadFromFile(param.otp));
-    } catch (std::exception& e) {
-      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
-      return 1;
-    }
-
-    if (param.is_mlc) {
-      // mlc
-      key = otp->GetMLCKey();
-    } else {
-      // usb
-      std::unique_ptr<SEEPROM> seeprom;
-      try {
-        seeprom.reset(SEEPROM::LoadFromFile(param.seeprom));
-      } catch (std::exception& e) {
-        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
-        return 1;
-      }
-      key = seeprom->GetUSBKey(*otp);
-    }
+    auto key = get_key(param.type, otp_path, seeprom_path);
     auto device = std::make_shared<FileDevice>(param.file, 9);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
     wfs.reset(new Wfs(device, key));
diff --git a/wfs-info/src/main.cpp b/wfs-info/src/main.cpp
index 1dda89284b3f..b3bf979bf86c 100644
--- a/wfs-info/src/main.cpp
+++ b/wfs-info/src/main.cpp
@@ -93,70 +93,77 @@ void dumpdir(int depth, const std::shared_ptr<Directory>& dir, const std::filesy
   }
 }
 
+std::optional<std::vector<std::byte>> get_key(std::string type,
+                                              std::optional<std::string> otp_path,
+                                              std::optional<std::string> seeprom_path) {
+  if (type == "mlc") {
+    if (!otp_path)
+      throw std::runtime_error("missing otp");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    return otp->GetMLCKey();
+  } else if (type == "usb") {
+    if (!otp_path || !seeprom_path)
+      throw std::runtime_error("missing seeprom");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    std::unique_ptr<SEEPROM> seeprom(SEEPROM::LoadFromFile(*seeprom_path));
+    return seeprom->GetUSBKey(*otp);
+  } else if (type == "plain") {
+    return std::nullopt;
+  } else {
+    throw std::runtime_error("unexpected type");
+  }
+}
+
 int main(int argc, char* argv[]) {
   try {
-    boost::program_options::options_description desc("Allowed options");
-    std::string wfs_path;
-    desc.add_options()("help", "produce help message")("input", boost::program_options::value<std::string>(),
-                                                       "input file")(
-        "otp", boost::program_options::value<std::string>(), "otp file")(
-        "seeprom", boost::program_options::value<std::string>(), "seeprom file (required if usb)")(
-        "mlc", "device is mlc (default: device is usb)")("usb", "device is usb");
-
-    boost::program_options::variables_map vm;
-    boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
-    boost::program_options::notify(vm);
-
-    bool bad = false;
-    if (!vm.count("input")) {
-      std::cerr << "Missing input file (--input)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("otp")) {
-      std::cerr << "Missing otp file (--otp)" << std::endl;
-      bad = true;
-    }
-    if ((!vm.count("seeprom") && !vm.count("mlc"))) {
-      std::cerr << "Missing seeprom file (--seeprom)" << std::endl;
-      bad = true;
-    }
-    if (vm.count("mlc") + vm.count("usb") > 1) {
-      std::cerr << "Can't specify both --mlc and --usb" << std::endl;
-      bad = true;
-    }
-    if (vm.count("help") || bad) {
-      std::cout << "Usage: wfs-extract --input <input file> --output <output directory> --otp <opt path> [--seeprom "
-                   "<seeprom path>] [--mlc] [--usb] [--dump-path <directory to dump>] [--verbose]"
-                << std::endl;
-      std::cout << desc << "\n";
-      return 1;
-    }
+    std::string input_path, type;
+    std::optional<std::string> seeprom_path, otp_path;
 
-    std::vector<std::byte> key;
-    std::unique_ptr<OTP> otp;
-    // open otp
     try {
-      otp.reset(OTP::LoadFromFile(vm["otp"].as<std::string>()));
-    } catch (std::exception& e) {
-      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
-      return 1;
-    }
+      boost::program_options::options_description desc("options");
+      desc.add_options()("help", "produce help message");
 
-    if (vm.count("mlc")) {
-      // mlc
-      key = otp->GetMLCKey();
-    } else {
-      // usb
-      std::unique_ptr<SEEPROM> seeprom;
-      try {
-        seeprom.reset(SEEPROM::LoadFromFile(vm["seeprom"].as<std::string>()));
-      } catch (std::exception& e) {
-        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
-        return 1;
+      desc.add_options()("input", boost::program_options::value<std::string>(&input_path)->required(), "input file")(
+          "type", boost::program_options::value<std::string>(&type)->default_value("usb")->required(),
+          "file type (usb/mlc/plain)")("otp", boost::program_options::value<std::string>(),
+                                       "otp file (for usb/mlc types)")(
+          "seeprom", boost::program_options::value<std::string>(), "seeprom file (for usb type)");
+
+      boost::program_options::variables_map vm;
+      boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
+
+      if (vm.count("help")) {
+        std::cout << "usage: wfs-info --input <input file> [--type <type>]" << std::endl
+                  << "                [--otp <path> [--seeprom <path>]]" << std::endl
+                  << std::endl
+                  << std::endl;
+        std::cout << desc << std::endl;
+        return 0;
       }
-      key = seeprom->GetUSBKey(*otp);
+
+      boost::program_options::notify(vm);
+
+      // Fill arguments
+      if (vm.count("otp"))
+        otp_path = vm["otp"].as<std::string>();
+      if (vm.count("seeprom"))
+        seeprom_path = vm["seeprom"].as<std::string>();
+
+      if (type != "usb" && type != "mlc" && type != "plain")
+        throw boost::program_options::error("Invalid input type (valid types: usb/mlc/plain)");
+      if (type != "plain" && !otp_path)
+        throw boost::program_options::error("Missing --otp");
+      if (type == "usb" && !seeprom_path)
+        throw boost::program_options::error("Missing --seeprom");
+
+    } catch (const boost::program_options::error& e) {
+      std::cerr << "Error: " << e.what() << std::endl;
+      std::cerr << "Use --help to display program options" << std::endl;
+      return 1;
     }
-    auto device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9);
+
+    auto key = get_key(type, otp_path, seeprom_path);
+    auto device = std::make_shared<FileDevice>(input_path, 9);
     Wfs::DetectDeviceSectorSizeAndCount(device, key);
     std::cout << "Allocator state:" << std::endl;
     dumpdir(0, throw_if_error(Wfs(device, key).GetRootArea()->GetRootDirectory()), {});
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index c2ee0de99cb0..3698bb4236c8 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -29,8 +29,8 @@ class ReencryptorBlocksDevice final : public BlocksDevice {
     uint32_t iv;
     bool encrypted;
   };
-  ReencryptorBlocksDevice(const std::shared_ptr<Device>& device, const std::span<std::byte>& key)
-      : BlocksDevice(device, key) {}
+  ReencryptorBlocksDevice(std::shared_ptr<Device> device, std::optional<std::vector<std::byte>> key = std::nullopt)
+      : BlocksDevice(std::move(device), std::move(key)) {}
   ~ReencryptorBlocksDevice() final override = default;
 
   bool ReadBlock(uint32_t block_number,
@@ -139,101 +139,115 @@ void exploreDir(const std::shared_ptr<Directory>& dir, const std::filesystem::pa
   }
 }
 
+std::optional<std::vector<std::byte>> get_key(std::string type,
+                                              std::optional<std::string> otp_path,
+                                              std::optional<std::string> seeprom_path) {
+  if (type == "mlc") {
+    if (!otp_path)
+      throw std::runtime_error("missing otp");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    return otp->GetMLCKey();
+  } else if (type == "usb") {
+    if (!otp_path || !seeprom_path)
+      throw std::runtime_error("missing seeprom");
+    std::unique_ptr<OTP> otp(OTP::LoadFromFile(*otp_path));
+    std::unique_ptr<SEEPROM> seeprom(SEEPROM::LoadFromFile(*seeprom_path));
+    return seeprom->GetUSBKey(*otp);
+  } else if (type == "plain") {
+    return std::nullopt;
+  } else {
+    throw std::runtime_error("unexpected type");
+  }
+}
+
 int main(int argc, char* argv[]) {
   try {
-    boost::program_options::options_description desc("Allowed options");
-    std::string wfs_path;
-    desc.add_options()("help", "produce help message")("input", boost::program_options::value<std::string>(),
-                                                       "input file")(
-        "output", boost::program_options::value<std::string>(),
-        "output file (if not specified, reencrypt the input file)")(
-        "input-otp", boost::program_options::value<std::string>(), "input otp file")(
-        "input-seeprom", boost::program_options::value<std::string>(), "input seeprom file (required if usb)")(
-        "output-otp", boost::program_options::value<std::string>(), "output otp file")(
-        "output-seeprom", boost::program_options::value<std::string>(), "output seeprom file (required if usb)")(
-        "mlc", "device is mlc (default: device is usb)")("usb", "device is usb");
-
-    boost::program_options::variables_map vm;
-    boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
-    boost::program_options::notify(vm);
-
-    bool bad = false;
-    if (!vm.count("input")) {
-      std::cerr << "Missing input file (--input)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("input-otp")) {
-      std::cerr << "Missing input otp file (--input-otp)" << std::endl;
-      bad = true;
-    }
-    if (!vm.count("output-otp")) {
-      std::cerr << "Missing output otp file (--output-otp)" << std::endl;
-      bad = true;
-    }
-    if ((!vm.count("input-seeprom") && !vm.count("mlc"))) {
-      std::cerr << "Missing input seeprom file (--input-seeprom)" << std::endl;
-      bad = true;
-    }
-    if ((!vm.count("output-seeprom") && !vm.count("mlc"))) {
-      std::cerr << "Missing output seeprom file (--output-seeprom)" << std::endl;
-      bad = true;
-    }
-    if (vm.count("mlc") + vm.count("usb") > 1) {
-      std::cerr << "Can't specify both --mlc and --usb" << std::endl;
-      bad = true;
-    }
-    if (vm.count("help") || bad) {
-      std::cout << "Usage: wfs-reencryptor --input <input file> [--output <output file>] --input-otp <input otp path> "
-                   "--output-otp "
-                   "<output otp path> [--input-seeprom <input seeprom path> --output-seeprom <outpu seeprom path>] "
-                   "[--mlc] [--usb]"
-                << std::endl;
-      std::cout << desc << "\n";
-      return 1;
-    }
+    std::string input_path, input_type, output_type;
+    std::optional<std::string> output_path, input_seeprom_path, input_otp_path, output_seeprom_path, output_otp_path;
 
-    std::vector<std::byte> input_key, output_key;
-    std::unique_ptr<OTP> input_otp, output_otp;
-    // open otp
     try {
-      input_otp.reset(OTP::LoadFromFile(vm["input-otp"].as<std::string>()));
-      output_otp.reset(OTP::LoadFromFile(vm["output-otp"].as<std::string>()));
-    } catch (std::exception& e) {
-      std::cerr << "Failed to open OTP: " << e.what() << std::endl;
-      return 1;
-    }
+      boost::program_options::options_description desc("options");
+      desc.add_options()("help", "produce help message");
 
-    if (vm.count("mlc")) {
-      // mlc
-      input_key = input_otp->GetMLCKey();
-      output_key = output_otp->GetMLCKey();
-    } else {
-      // usb
-      std::unique_ptr<SEEPROM> input_seeprom, output_seeprom;
-      try {
-        input_seeprom.reset(SEEPROM::LoadFromFile(vm["input-seeprom"].as<std::string>()));
-        output_seeprom.reset(SEEPROM::LoadFromFile(vm["output-seeprom"].as<std::string>()));
-      } catch (std::exception& e) {
-        std::cerr << "Failed to open SEEPROM: " << e.what() << std::endl;
-        return 1;
+      desc.add_options()("input", boost::program_options::value<std::string>(&input_path)->required(), "input file")(
+          "input-type", boost::program_options::value<std::string>(&input_type)->default_value("usb")->required(),
+          "input file type (usb/mlc/plain)")("input-otp", boost::program_options::value<std::string>(),
+                                             "input otp file (for usb/mlc types)")(
+          "input-seeprom", boost::program_options::value<std::string>(), "input seeprom file (for usb type)");
+
+      desc.add_options()("output", boost::program_options::value<std::string>(),
+                         "output file (default: reencrypt the input file)")(
+          "output-type", boost::program_options::value<std::string>(), "output file type (default: same as input)")(
+          "output-otp", boost::program_options::value<std::string>(), "output otp file (for usb/mlc types)")(
+          "output-seeprom", boost::program_options::value<std::string>(), "output seeprom file (for usb type)");
+
+      boost::program_options::variables_map vm;
+      boost::program_options::store(boost::program_options::parse_command_line(argc, argv, desc), vm);
+
+      if (vm.count("help")) {
+        std::cout << "usage: wfs-reencryptor --input <input file> [--output <output file>]" << std::endl
+                  << "                       [--input-type <type>] [--input-otp <path> [--input-seeprom <path>]]"
+                  << std::endl
+                  << "                       [--output-type <type>] [--output-otp <path> [--output-seeprom <path>]]"
+                  << std::endl
+                  << std::endl;
+        std::cout << desc << std::endl;
+        return 0;
       }
-      input_key = input_seeprom->GetUSBKey(*input_otp);
-      output_key = output_seeprom->GetUSBKey(*output_otp);
+
+      boost::program_options::notify(vm);
+
+      // Fill arguments
+
+      if (vm.count("output"))
+        output_path = vm["output"].as<std::string>();
+
+      output_type = vm.count("output-type") ? vm["output-type"].as<std::string>() : input_type;
+
+      if (vm.count("input-otp"))
+        input_otp_path = vm["input-otp"].as<std::string>();
+      if (vm.count("input-seeprom"))
+        input_seeprom_path = vm["input-seeprom"].as<std::string>();
+      if (vm.count("output-otp"))
+        output_otp_path = vm["output-otp"].as<std::string>();
+      if (vm.count("output-seeprom"))
+        output_seeprom_path = vm["output-seeprom"].as<std::string>();
+
+      if (input_type != "usb" && input_type != "mlc" && input_type != "plain")
+        throw boost::program_options::error("Invalid input type (valid types: usb/mlc/plain)");
+      if (output_type != "usb" && output_type != "mlc" && output_type != "plain")
+        throw boost::program_options::error("Invalid output type (valid types: usb/mlc/plain)");
+      if (input_type != "plain" && !input_otp_path)
+        throw boost::program_options::error("Missing --input-otp");
+      if (output_type != "plain" && !output_otp_path)
+        throw boost::program_options::error("Missing --output-otp");
+      if (input_type == "usb" && !input_seeprom_path)
+        throw boost::program_options::error("Missing --input-seeprom");
+      if (output_type == "usb" && !output_seeprom_path)
+        throw boost::program_options::error("Missing --output-seeprom");
+
+    } catch (const boost::program_options::error& e) {
+      std::cerr << "Error: " << e.what() << std::endl;
+      std::cerr << "Use --help to display program options" << std::endl;
+      return 1;
     }
-    auto input_device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9, 0, vm.count("output"));
+
+    auto input_key = get_key(input_type, input_otp_path, input_seeprom_path);
+    auto output_key = get_key(output_type, output_otp_path, output_seeprom_path);
+
+    auto input_device = std::make_shared<FileDevice>(input_path, 9, 0, !!output_path);
     Wfs::DetectDeviceSectorSizeAndCount(input_device, input_key);
 
-    auto output_device =
-        vm.count("output")
-            ? std::make_shared<FileDevice>(vm["output"].as<std::string>(), input_device->Log2SectorSize(),
-                                           input_device->SectorsCount(), /*read_only=*/false, /*open_create=*/true)
-            : input_device;
+    auto output_device = output_path ? std::make_shared<FileDevice>(*output_path, input_device->Log2SectorSize(),
+                                                                    input_device->SectorsCount(),
+                                                                    /*read_only=*/false, /*open_create=*/true)
+                                     : input_device;
 
     std::cout << "Exploring blocks..." << std::endl;
     auto reencryptor = std::make_shared<ReencryptorBlocksDevice>(input_device, input_key);
     exploreDir(throw_if_error(Wfs(reencryptor).GetRootArea()->GetRootDirectory()), {});
     std::cout << std::format("Found {} blocks! Reencrypting...\n", reencryptor->blocks().size());
-    reencryptor->Reencrypt(std::make_shared<BlocksDevice>(output_device, output_key));
+    reencryptor->Reencrypt(std::make_shared<ReencryptorBlocksDevice>(output_device, output_key));
     std::cout << "Done!" << std::endl;
   } catch (std::exception& e) {
     std::cerr << "Error: " << e.what() << std::endl;
diff --git a/wfslib b/wfslib
index f386ff0c1610..fc62c3e97a43 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit f386ff0c161002788ed4805125e677663a6e14ae
+Subproject commit fc62c3e97a437c2dfe2a01cb52f93bd82abfc5f8
