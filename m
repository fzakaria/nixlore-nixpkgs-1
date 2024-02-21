From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pterodactyl-wings: init at 1.11.8
Date: Wed, 21 Feb 2024 22:17:24 +0000
Message-ID: <290495.patch.b3160a243baf@nixpkgs.nixlore.dev>
In-Reply-To: <290495@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495/commits/b3160a243baf0c7ac1c592395ec6f10ce4d4809e
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pt/pterodactyl-wings/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/pt/pterodactyl-wings/package.nix

diff --git a/pkgs/by-name/pt/pterodactyl-wings/package.nix b/pkgs/by-name/pt/pterodactyl-wings/package.nix
new file mode 100644
index 000000000000..85bde1accb94
--- /dev/null
+++ b/pkgs/by-name/pt/pterodactyl-wings/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+buildGoModule rec {
+  name = "pterodactyl-wings";
+  version = "1.11.8";
+
+  meta = with lib; {
+    description = "The server control plane for Pterodactyl Panel. Written from the ground-up with security, speed, and stability in mind.";
+    homepage    = "https://github.com/pterodactyl/wings";
+    license     = licenses.mit;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ melvyn2 ];
+  };
+
+  src = fetchFromGitHub {
+    owner = "pterodactyl";
+    repo = "wings";
+    rev = "v${version}";
+    hash = "sha256-JzbxROashDAL4NSeqMcWR9PgFqe9peBNpeofA347oE4=";
+  };
+
+  ldflags = [ "-s" "-w" "-X" "github.com/pterodactyl/wings/system.Version=${version}" ];
+  vendorHash = "sha256-fn+U91jX/rmL/gdMwRAIDEj/m0Zqgy81BUyv4El7Qxw=";
+}
