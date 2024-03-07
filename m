From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-kafka-adapter: init at 1.9.0
Date: Thu, 07 Mar 2024 04:24:41 +0000
Message-ID: <293953.patch.845d3848dc9c@nixpkgs.nixlore.dev>
In-Reply-To: <293953@nixpkgs.nixlore.dev>
References: <293953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293953/commits/845d3848dc9cefcc784b4db767c40069f1d2da05
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-kafka-adapter/package.nix   | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-kafka-adapter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix b/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix
new file mode 100644
index 000000000000..1c0212ba2902
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-kafka-adapter/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nixosTests
+}:
+
+buildGoModule rec {
+  pname = "prometheus-kafka-adapter";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "Telefonica";
+    repo = "prometheus-kafka-adapter";
+    rev = version;
+    hash = "sha256-nL6NSLG2POgnIvaQ7JWahKCnnOh3/ZatM22kxZ6CNTQ=";
+  };
+
+  vendorHash = null;
+
+  meta = with lib; {
+    description = "Prometheus remote write adapter for Apache Kafka";
+    homepage = "https://github.com/Telefonica/prometheus-kafka-adapter";
+    changelog = "https://github.com/Telefonica/prometheus-kafka-adapter/releases/tag/${src.rev}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ illustris ];
+    mainProgram = pname;
+    platforms = [ "x86_64-linux" ];
+  };
+}
