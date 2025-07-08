From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-car: init at 2.16.0
Date: Tue, 08 Jul 2025 15:17:27 +0000
Message-ID: <423507.patch.49c595eeac6d@nixpkgs.nixlore.dev>
In-Reply-To: <423507@nixpkgs.nixlore.dev>
References: <423507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423507/commits/49c595eeac6d0de4ade4b03f1c1d2816021d4255
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-car/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/go/go-car/package.nix

diff --git a/pkgs/by-name/go/go-car/package.nix b/pkgs/by-name/go/go-car/package.nix
new file mode 100644
index 000000000000..e53a218e8441
--- /dev/null
+++ b/pkgs/by-name/go/go-car/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  libpcap,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-car";
+  version = "2.16.0";
+
+  src = fetchFromGitHub {
+    owner = "ipld";
+    repo = "go-car";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ams0SK9Dz9McW3GLwyndCrRluvaaJiychbZX1pSW3Nw=";
+  };
+
+  modRoot = "cmd";
+  subPackages = [ "car" ];
+
+  vendorHash = "sha256-ZbMhX4H1rHdkdK6YIGDmSzro9q9PmkYvx9UhBaJ/i4M=";
+
+  buildInputs = [ libpcap ];
+
+  ldflags = [ "-s" ];
+
+  meta = {
+    description = "Content addressable archive utility";
+    homepage = "https://github.com/ipld/go-car";
+    changelog = "https://github.com/ipld/go-car/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ malik ];
+    mainProgram = "car";
+  };
+})
