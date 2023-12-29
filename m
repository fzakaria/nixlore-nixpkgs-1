From: "Little Starfire" <ltstf1re@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webtunnel: init at unstable-2023-10-16
Date: Fri, 29 Dec 2023 08:08:57 +0000
Message-ID: <277487.patch.cbe9c7b49238@nixpkgs.nixlore.dev>
In-Reply-To: <277487@nixpkgs.nixlore.dev>
References: <277487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277487/commits/cbe9c7b49238592fec6422f3fef211e94e7357ae
X-GitHub-Login: lsf1re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webtunnel/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/we/webtunnel/package.nix

diff --git a/pkgs/by-name/we/webtunnel/package.nix b/pkgs/by-name/we/webtunnel/package.nix
new file mode 100644
index 000000000000..fb241ce1f0ab
--- /dev/null
+++ b/pkgs/by-name/we/webtunnel/package.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildGoModule
+, fetchFromGitLab
+, unstableGitUpdater
+}:
+
+buildGoModule rec {
+  pname = "webtunnel";
+  version = "unstable-2023-10-16";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.torproject.org";
+    group = "tpo";
+    owner = "anti-censorship/pluggable-transports";
+    repo = "webtunnel";
+    rev = "ae511e2d67297b8b32fdb173549cac7b9f64f45b";
+    hash = "sha256-WVNxBg1MNvdAqpms6aHP0WN2/zDRXUaktjH+gf35LZw=";
+  };
+
+  vendorHash = "sha256-rL2ju4hmAxEw8hbqrxDnxXFa6BByNBBi9dHLx/okOKk=";
+
+  passthru.updateScript = unstableGitUpdater { url = meta.homepage; };
+
+  meta = with lib; {
+    description = "Pluggable Transport based on HTTP Upgrade(HTTPT)";
+    homepage = "https://gitlab.torproject.org/tpo/anti-censorship/pluggable-transports/webtunnel";
+    maintainers = with maintainers; [ ltstf1re ];
+    license = licenses.mit;
+  };
+}
