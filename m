From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] atproto-goat: init at 0-unstable-2024-10-08
Date: Tue, 22 Oct 2024 00:13:07 +0000
Message-ID: <350376.patch.72a59120a17a@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/72a59120a17a75d1d3e365280d86a39cb156b06f
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atproto-goat/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/at/atproto-goat/package.nix

diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
new file mode 100644
index 000000000000..0874fe7f103a
--- /dev/null
+++ b/pkgs/by-name/at/atproto-goat/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+buildGoModule rec {
+  pname = "atproto-goat";
+  version = "0-unstable-2024-10-08";
+
+  src = fetchFromGitHub {
+    owner = "bluesky-social";
+    repo = "indigo";
+    rev = "06bacb465af714feb77609566aba15ab1ed41e24";
+    hash = "sha256-wWsE3sAGZQmOBVqTgy4RjoU8zmtuvyQIj9DjwSbtmKw=";
+  };
+
+  postPatch = ''
+    substituteInPlace cmd/goat/main.go \
+      --replace-fail "versioninfo.Short()" '"${version}"' \
+      --replace-fail '"github.com/carlmjohnson/versioninfo"' ""
+  '';
+
+  vendorHash = "sha256-T+jtxubVKskrLGTUa4RI24o/WTSFCBk60HhyCFujPOI=";
+
+  subPackages = [ "cmd/goat" ];
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Go AT protocol CLI tool";
+    homepage = "https://github.com/bluesky-social/indigo/blob/main/cmd/goat/README.md";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ pyrox0 ];
+    mainProgram = "goat";
+  };
+}
