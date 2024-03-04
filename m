From: "ztmzzz" <ztmzzz@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trzsz-ssh: init at 0.1.18
Date: Mon, 04 Mar 2024 10:32:41 +0000
Message-ID: <293203.patch.f09c0052cfaf@nixpkgs.nixlore.dev>
In-Reply-To: <293203@nixpkgs.nixlore.dev>
References: <293203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293203/commits/f09c0052cfafd3c4d4661356ee4516478430a7ec
X-GitHub-Login: ztmzzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/tr/trzsz-ssh/package.nix

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
new file mode 100644
index 000000000000..a07ab949a4de
--- /dev/null
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "trzsz-ssh";
+  version = "0.1.18";
+
+  src = fetchFromGitHub {
+    owner = "trzsz";
+    repo = "trzsz-ssh";
+    rev = "v${version}";
+    hash = "sha256-xgcAzW+toUGccLTsoKMeyzbB//nTYj5nn3wEbptRX0U=";
+  };
+
+  vendorHash = "sha256-WYc7Ls3NMsKi/eDr2CX1ATKCIHoiWecZ8WvqscWxS1U=";
+
+  meta = with lib; {
+    description = "An alternative to ssh client, offers additional useful features";
+    homepage = "https://github.com/trzsz/trzsz-ssh";
+    license = licenses.mit;
+    maintainers = [maintainers.ztmzzz];
+    mainProgram = "tssh";
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;
+  };
+}
