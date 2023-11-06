From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tftui: init at v0.8
Date: Mon, 06 Nov 2023 12:33:53 +0000
Message-ID: <265844.patch.88fe28623d43@nixpkgs.nixlore.dev>
In-Reply-To: <265844@nixpkgs.nixlore.dev>
References: <265844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265844/commits/88fe28623d43f5ee28fe6e5542e4ae3833966bdb
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/tftui/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/tftui/default.nix

diff --git a/pkgs/applications/networking/cluster/tftui/default.nix b/pkgs/applications/networking/cluster/tftui/default.nix
new file mode 100644
index 000000000000..59481bf513d2
--- /dev/null
+++ b/pkgs/applications/networking/cluster/tftui/default.nix
@@ -0,0 +1,47 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+let
+  version = "0.8";
+  tag = "v${version}";
+in
+python3.pkgs.buildPythonApplication rec {
+  inherit version;
+  pname = "tftui";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "idoavrah";
+    repo = "terraform-tui";
+    rev = "refs/tags/${tag}";
+    hash = "sha256-C4P4pmsavktAUnS4tqAnJHF8hz5AoUk/TDPt27eoagw=";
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
+    requests
+    textual
+  ];
+
+  meta = with lib; {
+    description = "TFTUI is a powerful textual GUI that empowers users to effortlessly view and interact with their Terraform state.";
+    homepage = "https://github.com/idoavrah/terraform-tui";
+    changelog = "https://github.com/idoavrah/terraform-tui/releases/tag/${tag}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ srounce ];
+    mainProgram = "tftui";
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0ee6eccca40..b725dacaebdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42105,4 +42105,6 @@ with pkgs;
   code-maat = callPackage ../development/tools/code-maat {};
 
   mdhtml = callPackage ../tools/text/mdhtml { };
+
+  tftui = callPackage ../applications/networking/cluster/tftui { };
 }
