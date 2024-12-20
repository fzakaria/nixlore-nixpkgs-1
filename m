From: "Frede Braendstrup" <frederikbraendstrup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tlm: init at unstable
Date: Fri, 20 Dec 2024 23:00:07 +0000
Message-ID: <366952.patch.67146764bb1d@nixpkgs.nixlore.dev>
In-Reply-To: <366952@nixpkgs.nixlore.dev>
References: <366952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366952/commits/67146764bb1db04cd0f872bc9b63bd7f419d2690
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlm/package.nix | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlm/package.nix

diff --git a/pkgs/by-name/tl/tlm/package.nix b/pkgs/by-name/tl/tlm/package.nix
new file mode 100644
index 000000000000..e681dc4ea71f
--- /dev/null
+++ b/pkgs/by-name/tl/tlm/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  unstableGitUpdater,
+  ollama,
+}:
+
+buildGoModule rec {
+  pname = "tlm";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "yusufcanb";
+    repo = "tlm";
+    rev = "${version}";
+    hash = "sha256-UKvgwn8yvjcREWhmwLIN8Vpbn8Ud/7wu+IluAXTVZRY=";
+  };
+  buildInputs = [ ollama ];
+  vendorHash = "sha256-hd/xj/PX0p7Ol0zan420QQzXbZLoDZRI1VQmcraeOTc=";
+
+  # Test expects a config file, so we create an empty one
+  checkPhase = ''
+    touch .tlm
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Local CLI Copilot, powered by CodeLLaMa. 💻🦙 ";
+    homepage = "https://github.com/yusufcanb/tlm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fredeb ];
+  };
+}
