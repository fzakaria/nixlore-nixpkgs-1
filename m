From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Add two demo deno packages for testing
Date: Wed, 10 Jul 2024 02:53:54 +0000
Message-ID: <326003.patch.4dee08af9c2b@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003/commits/4dee08af9c2b890f6fb8a571e4c143ff1cd7fa85
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../department-of-misinformation/package.nix  | 32 +++++++++++++++++++
 pkgs/by-name/le/lesskey/package.nix           | 28 ++++++++++++++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/de/department-of-misinformation/package.nix
 create mode 100644 pkgs/by-name/le/lesskey/package.nix

diff --git a/pkgs/by-name/de/department-of-misinformation/package.nix b/pkgs/by-name/de/department-of-misinformation/package.nix
new file mode 100644
index 000000000000..6dcd010e9bd2
--- /dev/null
+++ b/pkgs/by-name/de/department-of-misinformation/package.nix
@@ -0,0 +1,32 @@
+{
+  buildDenoApplication,
+  lib,
+  fetchFromGitHub,
+}:
+buildDenoApplication {
+  pname = "department-of-misinformation";
+  version = "0unstable";
+
+  src = fetchFromGitHub {
+    owner = "zebreus";
+    repo = "department-of-misinformation";
+    rev = "a6f2c780d9b2cd0f6dae01ee769d151a1417ee03";
+    hash = "sha256-UBKSMchw6uE3fEuduiilC3nY0xPQqU/jfnOH1jiWO7E=";
+  };
+  mainScript = "server.ts";
+  denoDepsHash = "sha256-KaZWHX7MNVaGwMt/ubr+YObeXkUq8C7rxA5KA/YKW3Y=";
+  compile = true;
+  runtimeFlags = [
+    "--allow-read"
+    "--allow-env"
+    "--allow-net"
+    "--allow-write"
+  ];
+
+  meta = with lib; {
+    description = "Experimental activitypub server where infra can post status updates";
+    homepage = "https://github.com/zebreus/department-of-misinformation";
+    license = licenses.mit;
+    maintainers = [ maintainers.zebreus ];
+  };
+}
diff --git a/pkgs/by-name/le/lesskey/package.nix b/pkgs/by-name/le/lesskey/package.nix
new file mode 100644
index 000000000000..ac0d9a3e7155
--- /dev/null
+++ b/pkgs/by-name/le/lesskey/package.nix
@@ -0,0 +1,28 @@
+{
+  buildDenoApplication,
+  lib,
+  fetchFromGitHub,
+  ...
+}:
+buildDenoApplication rec {
+  pname = "lesskey";
+  version = "0.1.0-prealpha";
+
+  src = fetchFromGitHub {
+    owner = "AsPulse";
+    repo = "lesskey";
+    rev = "v${version}";
+    hash = "sha256-SM6d8Bo6icz7i5CMzkZQwUh4zMu13RPJeI1Uq9bk8jY=";
+  };
+  mainScript = "src/index.ts";
+  denoDepsHash = "sha256-ChBa2kJMqZFrelj7tJebEkmm40TZDX18h8NI3Rh1r9g=";
+  denoJson = "deno.jsonc";
+  denoLock = "deno.lock";
+
+  meta = with lib; {
+    description = "CLI client for misskey";
+    homepage = "https://github.com/AsPulse/lesskey";
+    license = licenses.mit;
+    maintainers = [ maintainers.zebreus ];
+  };
+}
