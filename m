From: "koolkdev" <koolkdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/72] change vector to array
Date: Tue, 01 Apr 2025 12:36:32 +0000
Message-ID: <395161.patch.2a18f8d8d19f@nixpkgs.nixlore.dev>
In-Reply-To: <395161@nixpkgs.nixlore.dev>
References: <395161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395161/commits/2a18f8d8d19f7021ea5910974637fba6e3d963a5
X-GitHub-Login: Hyphastorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 wfs-extract/src/main.cpp | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/wfs-extract/src/main.cpp b/wfs-extract/src/main.cpp
index 53e96d43453b..77cb208d7552 100644
--- a/wfs-extract/src/main.cpp
+++ b/wfs-extract/src/main.cpp
@@ -37,7 +37,7 @@ void dumpdir(const boost::filesystem::path& target,
         std::ofstream output_file((target / npath).string(), std::ios::binary | std::ios::out);
         size_t to_read = file->GetSize();
         File::stream stream(file);
-        std::vector<char> data(0x2000);
+        std::array<char, 0x2000> data;
         while (to_read > 0) {
           stream.read(&*data.begin(), std::min(data.size(), to_read));
           auto read = stream.gcount();
