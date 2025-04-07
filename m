From: "Diogo Correia" <dv_correia@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-xmlstruct: init at 1.10.0
Date: Mon, 07 Apr 2025 22:10:42 +0000
Message-ID: <396928.patch.6d392ea172f6@nixpkgs.nixlore.dev>
In-Reply-To: <396928@nixpkgs.nixlore.dev>
References: <396928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396928/commits/6d392ea172f661e109bc54ee35882c26b971b3ba
X-GitHub-Login: dvcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-xmlstruct/package.nix | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/go/go-xmlstruct/package.nix

diff --git a/pkgs/by-name/go/go-xmlstruct/package.nix b/pkgs/by-name/go/go-xmlstruct/package.nix
new file mode 100644
index 000000000000..e93841f889ec
--- /dev/null
+++ b/pkgs/by-name/go/go-xmlstruct/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "go-xmlstruct";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "twpayne";
+    repo = "go-xmlstruct";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7nDxLvTu/l3bbkG/MYFWqO0KGNfVVwW9/WqvKvj0wOc=";
+  };
+
+  vendorHash = "sha256-dxnMWxcWu67FI833bFoxy+5s2ELp3gXisLiTACZRzGU=";
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # The --help flag doesn't actually exist in goxmlstruct, causing it to return exit code 2,
+    # but this error condition is the only way to get the usage information.
+    output=$($out/bin/goxmlstruct --help 2>&1 || true)
+
+    if ! echo "$output" | grep -q "Usage of $out/bin/goxmlstruct:"; then
+      echo "Expected usage information not found in output"
+      echo "Got: $output"
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Generate Go structs from multiple XML documents";
+    mainProgram = "goxmlstruct";
+    homepage = "https://github.com/twpayne/go-xmlstruct";
+    changelog = "https://github.com/twpayne/go-xmlstruct/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dvcorreia ];
+  };
+})
