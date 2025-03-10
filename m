From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] gnu-efi_3: init at 3.0.19
Date: Mon, 10 Mar 2025 17:33:47 +0000
Message-ID: <388761.patch.4d057a792466@nixpkgs.nixlore.dev>
In-Reply-To: <388761@nixpkgs.nixlore.dev>
References: <388761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388761/commits/4d057a7924668c163aa2675c1c1705b0ff77daaa
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNU-EFI was updated to 4.0.0, however rEFInd does not support 4.0.0 yet,
so we have to keep GNU-EFI 3.
---
 pkgs/by-name/gn/gnu-efi_3/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnu-efi_3/package.nix

diff --git a/pkgs/by-name/gn/gnu-efi_3/package.nix b/pkgs/by-name/gn/gnu-efi_3/package.nix
new file mode 100644
index 000000000000..ad04a677616e
--- /dev/null
+++ b/pkgs/by-name/gn/gnu-efi_3/package.nix
@@ -0,0 +1,20 @@
+{
+  fetchFromGitHub,
+  gnu-efi,
+  refind,
+}:
+
+gnu-efi.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    version = "3.0.19";
+    src = fetchFromGitHub {
+      owner = "ncroxon";
+      repo = "gnu-efi";
+      rev = finalAttrs.version;
+      hash = "sha256-xtiKglLXm9m4li/8tqbOsyM6ThwGhyu/g4kw5sC4URY=";
+    };
+    passthru.tests = {
+      inherit refind;
+    };
+  }
+)
