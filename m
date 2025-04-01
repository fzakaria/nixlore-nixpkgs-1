From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/72] update wfslib
Date: Tue, 01 Apr 2025 12:36:33 +0000
Message-ID: <395161.patch.73bde5aa41e4@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/73bde5aa41e4cabb27e29cbf4fd42a2fa6d4ae73
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/build.yml    | 2 +-
 wfs-extract/src/main.cpp       | 4 ++--
 wfs-file-injector/src/main.cpp | 8 ++++----
 wfs-fuse/src/wfs-fuse.cpp      | 6 +++---
 wfslib                         | 2 +-
 5 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 83fef704704e..693601708da1 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -6,7 +6,7 @@ jobs:
   build:
     strategy:
       matrix:
-        platform: [ubuntu-latest, macos-latest, windows-latest]
+        platform: [ubuntu-latest, windows-latest] # macos-latest
     runs-on: ${{matrix.platform}}
 
     steps:
diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 77cb208d7552..c6c8e4c83dc7 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -35,7 +35,7 @@ void dumpdir(const boost::filesystem::path& target,
       else if (item->IsFile()) {
         auto file = std::dynamic_pointer_cast<File>(item);
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
-        size_t to_read = file->GetSize();
+        size_t to_read = file->Size();
         File::stream stream(file);
         std::array<char, 0x2000> data;
         while (to_read > 0) {
@@ -102,7 +102,7 @@ int main(int argc, char* argv[]) {
       return 1;
     }
 
-    std::vector<uint8_t> key;
+    std::vector<std::byte> key;
     std::unique_ptr<OTP> otp;
     // open otp
     try {
diff --git a/wfs-file-injector/src/main.cpp b/wfs-file-injector/src/main.cpp
index 3f10573cd82e..0159e269f6ae 100644
--- a/wfs-file-injector/src/main.cpp
+++ b/wfs-file-injector/src/main.cpp
@@ -64,7 +64,7 @@ int main(int argc, char* argv[]) {
       return 1;
     }
 
-    std::vector<uint8_t> key;
+    std::vector<std::byte> key;
     std::unique_ptr<OTP> otp;
     // open otp
     try {
@@ -108,9 +108,9 @@ int main(int argc, char* argv[]) {
       std::cerr << "Error: Didn't find file " << vm["inject-path"].as<std::string>() << " in wfs" << std::endl;
       return 1;
     }
-    if (file_size > file->GetSizeOnDisk()) {
+    if (file_size > file->SizeOnDisk()) {
       std::cerr << "Error: File to inject too big (wanted size: " << file_size
-                << " bytes, available size: " << file->GetSizeOnDisk() << ")" << std::endl;
+                << " bytes, available size: " << file->SizeOnDisk() << ")" << std::endl;
       return 1;
     }
     File::stream stream(file);
@@ -128,7 +128,7 @@ int main(int argc, char* argv[]) {
     }
     input_file.close();
     stream.close();
-    if (file_size < file->GetSize()) {
+    if (file_size < file->Size()) {
       file->Resize(file_size);
     }
     std::cout << "Done!" << std::endl;
diff --git a/wfs-fuse/src/wfs-fuse.cpp b/wfs-fuse/src/wfs-fuse.cpp
index 995fe6a1ea39..19dc0eefbdb8 100644
--- a/wfs-fuse/src/wfs-fuse.cpp
+++ b/wfs-fuse/src/wfs-fuse.cpp
@@ -26,7 +26,7 @@ static int wfs_getattr(const char* path, struct stat* stbuf) {
     return -ENOENT;
   if (item->IsDirectory()) {
     stbuf->st_mode = S_IFDIR | 0755;
-    stbuf->st_nlink = 2 + std::dynamic_pointer_cast<Directory>(item)->GetItemsCount();
+    stbuf->st_nlink = 2 + std::dynamic_pointer_cast<Directory>(item)->Size();
   } else if (item->IsLink()) {
     stbuf->st_mode = S_IFLNK | 0777;
     stbuf->st_nlink = 1;
@@ -34,7 +34,7 @@ static int wfs_getattr(const char* path, struct stat* stbuf) {
   } else if (item->IsFile()) {
     stbuf->st_mode = S_IFREG | 0444;
     stbuf->st_nlink = 1;
-    stbuf->st_size = std::dynamic_pointer_cast<File>(item)->GetSize();
+    stbuf->st_size = std::dynamic_pointer_cast<File>(item)->Size();
   } else {
     // Should not happen
     return -ENOENT;
@@ -194,7 +194,7 @@ int main(int argc, char* argv[]) {
   }
 
   try {
-    std::vector<uint8_t> key;
+    std::vector<std::byte> key;
     std::unique_ptr<OTP> otp;
     // open otp
     try {
diff --git a/wfslib b/wfslib
index a30a3badbfca..5bb2e9df2760 160000
--- a/wfslib
+++ b/wfslib
@@ -1 +1 @@
-Subproject commit a30a3badbfca5752b4a12dd32816598ac19e2dcf
+Subproject commit 5bb2e9df276095ba6e84f29725e09100333ac044
