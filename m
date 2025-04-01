From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/72] wfs-reencryptor made the output param optional, and allow giving existing file to output
Date: Tue, 01 Apr 2025 12:37:00 +0000
Message-ID: <395161.patch.3b1f395e9f41@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/3b1f395e9f41654452b3544d20f353398d613695
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 README.md                    |  4 ++--
 wfs-reencryptor/src/main.cpp | 19 ++++++++++---------
 wfslib                       |  2 +-
 3 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/README.md b/README.md
index 873981258411..9cdebaca4544 100644
--- a/README.md
+++ b/README.md
@@ -45,11 +45,11 @@ Allowed options:
 ### wfs-reencryptor
 A tool reencrypt a disk with a new key.
 ```
-Usage: wfs-reencryptor --input <input file> --output <output file> --input-otp <input otp path> --output-otp <output otp path> [--input-seeprom <input seeprom path> --output-seeprom <outpu seeprom path>] [--mlc] [--usb]
+Usage: wfs-reencryptor --input <input file> [--output <output file>] --input-otp <input otp path> --output-otp <output otp path> [--input-seeprom <input seeprom path> --output-seeprom <outpu seeprom path>] [--mlc] [--usb]
 Allowed options:
   --help                produce help message
   --input arg           input file
-  --output arg          output file
+  --output arg          output file (if not specified, reencrypt the input file)
   --input-otp arg       input otp file
   --input-seeprom arg   input seeprom file (required if usb)
   --output-otp arg      output otp file
diff --git a/wfs-reencryptor/src/main.cpp b/wfs-reencryptor/src/main.cpp
index 59d3afa9bcf5..03dd37aea7d5 100644
--- a/wfs-reencryptor/src/main.cpp
+++ b/wfs-reencryptor/src/main.cpp
@@ -141,7 +141,8 @@ int main(int argc, char* argv[]) {
     std::string wfs_path;
     desc.add_options()("help", "produce help message")("input", boost::program_options::value<std::string>(),
                                                        "input file")(
-        "output", boost::program_options::value<std::string>(), "output file")(
+        "output", boost::program_options::value<std::string>(),
+        "output file (if not specified, reencrypt the input file)")(
         "input-otp", boost::program_options::value<std::string>(), "input otp file")(
         "input-seeprom", boost::program_options::value<std::string>(), "input seeprom file (required if usb)")(
         "output-otp", boost::program_options::value<std::string>(), "output otp file")(
@@ -157,10 +158,6 @@ int main(int argc, char* argv[]) {
       std::cerr << "Missing input file (--input)" << std::endl;
       bad = true;
     }
-    if (!vm.count("output")) {
-      std::cerr << "Missing output file (--output)" << std::endl;
-      bad = true;
-    }
     if (!vm.count("input-otp")) {
       std::cerr << "Missing input otp file (--input-otp)" << std::endl;
       bad = true;
@@ -182,7 +179,7 @@ int main(int argc, char* argv[]) {
       bad = true;
     }
     if (vm.count("help") || bad) {
-      std::cout << "Usage: wfs-reencryptor --input <input file> --output <output file> --input-otp <input otp path> "
+      std::cout << "Usage: wfs-reencryptor --input <input file> [--output <output file>] --input-otp <input otp path> "
                    "--output-otp "
                    "<output otp path> [--input-seeprom <input seeprom path> --output-seeprom <outpu seeprom path>] "
                    "[--mlc] [--usb]"
@@ -219,11 +216,15 @@ int main(int argc, char* argv[]) {
       input_key = input_seeprom->GetUSBKey(*input_otp);
       output_key = output_seeprom->GetUSBKey(*output_otp);
     }
-    auto input_device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9);
+    auto input_device = std::make_shared<FileDevice>(vm["input"].as<std::string>(), 9, 0, vm.count("output"));
     Wfs::DetectDeviceSectorSizeAndCount(input_device, input_key);
+
     auto output_device =
-        std::make_shared<FileDevice>(vm["output"].as<std::string>(), input_device->Log2SectorSize(),
-                                     input_device->SectorsCount(), /*read_only=*/false, /*create=*/true);
+        vm.count("output")
+            ? std::make_shared<FileDevice>(vm["output"].as<std::string>(), input_device->Log2SectorSize(),
+                                           input_device->SectorsCount(), /*read_only=*/false, /*open_create=*/true)
+            : input_device;
+
     std::cout << "Exploring blocks..." << std::endl;
     auto reencryptor = std::make_shared<ReencryptorBlocksDevice>(input_device, input_key);
     exploreDir(throw_if_error(Wfs(reencryptor).GetRootArea()->GetRootDirectory()), {});
diff --git a/wfslib b/wfslib
index ba491a3b7020..631fe60c1a14 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit ba491a3b70207d41620f6a6befdba9e158c1db33
+Subproject commit 631fe60c1a14d676b583da699198621e75ffe67f
