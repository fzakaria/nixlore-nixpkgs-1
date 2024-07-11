From: "AveryanAlex" <alex@averyan.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npkill: init at 0.12.2
Date: Thu, 11 Jul 2024 21:25:49 +0000
Message-ID: <326387.patch.beffd3840113@nixpkgs.nixlore.dev>
In-Reply-To: <326387@nixpkgs.nixlore.dev>
References: <326387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326387/commits/beffd3840113591282ea7f07de96108591c7d658
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npkill/package.nix | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/np/npkill/package.nix

diff --git a/pkgs/by-name/np/npkill/package.nix b/pkgs/by-name/np/npkill/package.nix
new file mode 100644
index 000000000000..e62657a8931a
--- /dev/null
+++ b/pkgs/by-name/np/npkill/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildNpmPackage
+, fetchFromGitHub
+, nix-update-script
+}:
+
+buildNpmPackage rec {
+  pname = "npkill";
+  version = "0.12.2";
+
+  src = fetchFromGitHub {
+    owner = "voidcosmos";
+    repo = "npkill";
+    rev = "v${version}";
+    hash = "sha256-0pouc+5kl5bjaNYz81OD5FZppYXKdyMBRvEq/DedEV4=";
+  };
+
+  npmDepsHash = "sha256-3ggcr0KxWbO5mHRgtB5rzGYQvpDoiy9EyRS0O+9MJEI=";
+
+  strictDeps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Easily find and remove old and heavy node_modules folders";
+    homepage = "https://npkill.js.org";
+    changelog = "https://github.com/voidcosmos/npkill/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ averyanalex ];
+    mainProgram = "npkill";
+  };
+}
