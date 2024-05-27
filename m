From: "foxit64" <foxit64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shoutrrr: init at 0.8.0
Date: Mon, 27 May 2024 08:52:02 +0000
Message-ID: <315038.patch.d5a3e9d2df8c@nixpkgs.nixlore.dev>
In-Reply-To: <315038@nixpkgs.nixlore.dev>
References: <315038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315038/commits/d5a3e9d2df8c4942b4630874a9f490fa4eb818d7
X-GitHub-Login: foxit64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/shoutrrr/default.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/applications/misc/shoutrrr/default.nix

diff --git a/pkgs/applications/misc/shoutrrr/default.nix b/pkgs/applications/misc/shoutrrr/default.nix
new file mode 100644
index 000000000000..fc2ad5fe091c
--- /dev/null
+++ b/pkgs/applications/misc/shoutrrr/default.nix
@@ -0,0 +1,27 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+let
+  version = "0.8.0";
+in
+
+buildGoModule {
+  pname = "shoutrrr";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "containrrr";
+    repo = "shoutrrr";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-DGyFo2oRZ39r1awqh5AXjOL2VShABarFbOMIcEXlWq4=";
+  };
+
+  vendorHash = "sha256-+LDA3Q6OSxHwKYoO5gtNUryB9EbLe2jJtUbLXnA2Lug=";
+
+  meta = with lib; {
+    description = "Notification library for gophers and their furry friends";
+    homepage = "https://github.com/containrrr/shoutrrr";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    mainProgram = "shoutrrr";
+  };
+}
