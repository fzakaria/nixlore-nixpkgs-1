From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tftui: init at v0.9
Date: Mon, 04 Dec 2023 11:11:36 +0000
Message-ID: <272013.patch.06c75518399b@nixpkgs.nixlore.dev>
In-Reply-To: <272013@nixpkgs.nixlore.dev>
References: <272013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272013/commits/06c75518399be9e602987d8735b196753a48eb16
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tf/tftui/package.nix | 43 +++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/tf/tftui/package.nix

diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
new file mode 100644
index 000000000000..f7c82d481003
--- /dev/null
+++ b/pkgs/by-name/tf/tftui/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "tftui";
+  version = "0.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "idoavrah";
+    repo = "terraform-tui";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-7nNR9mueSEoO1sNxazyL4ViiO7e0vlGSINCCyaU/f1s=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "version = \"x.x.x\"" "version = \"${version}\""
+  '';
+
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    posthog
+    pyperclip
+    requests
+    textual
+  ];
+
+  meta = with lib; {
+    description = "A powerful textual GUI that empowers users to effortlessly view and interact with their Terraform state";
+    homepage = "https://github.com/idoavrah/terraform-tui";
+    changelog = "https://github.com/idoavrah/terraform-tui/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ srounce ];
+    mainProgram = "tftui";
+  };
+}
