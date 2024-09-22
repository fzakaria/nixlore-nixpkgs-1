From: "Yo'av Moshe" <nixpkgs@yoavmoshe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pipet: init at 0.2.1
Date: Sun, 22 Sep 2024 13:52:13 +0000
Message-ID: <343724.patch.7c408281af57@nixpkgs.nixlore.dev>
In-Reply-To: <343724@nixpkgs.nixlore.dev>
References: <343724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343724/commits/7c408281af5711f8e3cfa15dcbacdf9e903b9195
X-GitHub-Login: bjesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipet/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pi/pipet/package.nix

diff --git a/pkgs/by-name/pi/pipet/package.nix b/pkgs/by-name/pi/pipet/package.nix
new file mode 100644
index 000000000000..6a49e7d3c934
--- /dev/null
+++ b/pkgs/by-name/pi/pipet/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule rec {
+  pname = "pipet";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "bjesus";
+    repo = "pipet";
+    rev = version;
+    hash = "sha256-PqOx/aFI5gHt78th1nkSKlTGw/r1eU7Ggz5kvtjMCmI=";
+  };
+
+  vendorHash = "sha256-jNIjF5jxcpNLAjuWo7OG/Ac4l6NpQNCKzYUgdAoL+C4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.currentSha=${src.rev}"
+  ];
+
+  doCheck = false; # Requires network
+
+  meta = {
+    homepage = "https://github.com/bjesus/pipet";
+    description = "Scraping and extracting data from online assets";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bjesus ];
+    mainProgram = "pipet";
+  };
+}
