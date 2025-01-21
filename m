From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] systemd-network-generator-hcloud: init at 1.0
Date: Tue, 21 Jan 2025 14:42:36 +0000
Message-ID: <375551.patch.40e66f8aea9a@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551/commits/40e66f8aea9a8be1441187d011ecaaad4a7ab934
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sy/systemd-network-generator-hcloud/package.nix

diff --git a/pkgs/by-name/sy/systemd-network-generator-hcloud/package.nix b/pkgs/by-name/sy/systemd-network-generator-hcloud/package.nix
new file mode 100644
index 000000000000..ae55787ba532
--- /dev/null
+++ b/pkgs/by-name/sy/systemd-network-generator-hcloud/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+let
+  version = "1.0";
+in
+
+buildGoModule {
+  pname = "systemd-network-generator-hcloud";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "stephank";
+    repo = "systemd-network-generator-hcloud";
+    rev = "v${version}";
+    sha256 = "sha256-yzaEc0N7bXuZxqs4/D0pP6VNtVoMe2LwPGBjw5hzbXo=";
+  };
+
+  vendorHash = "sha256-l3uOzNt6e9gQvjXa/+rxfaLER2AOsWVXwgZgBqHzquU=";
+
+  postInstall = ''
+    mkdir -p $out/lib/systemd/system
+    substitute \
+      systemd-network-generator-hcloud.service.in \
+      $out/lib/systemd/system/systemd-network-generator-hcloud.service \
+      --replace-fail '{{LIBEXECDIR}}' "$out/bin"
+  '';
+
+  meta = with lib; {
+    description = "Generate network units from Hetzner Cloud server metadata";
+    homepage = "https://github.com/stephank/systemd-network-generator-hcloud";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ stephank ];
+    platforms = lib.platforms.linux;
+    mainProgram = "systemd-network-generator-hcloud";
+  };
+}
