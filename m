From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stevenblack-blocklist-ipv6: init at 3.15.5
Date: Fri, 17 Jan 2025 22:25:46 +0000
Message-ID: <374656.patch.82c177e5805d@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656/commits/82c177e5805d25388f32e8952b218ee699ff0f8d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/stevenblack-blocklist-ipv6/package.nix | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/st/stevenblack-blocklist-ipv6/package.nix

diff --git a/pkgs/by-name/st/stevenblack-blocklist-ipv6/package.nix b/pkgs/by-name/st/stevenblack-blocklist-ipv6/package.nix
new file mode 100644
index 000000000000..c9153282eb49
--- /dev/null
+++ b/pkgs/by-name/st/stevenblack-blocklist-ipv6/package.nix
@@ -0,0 +1,33 @@
+{
+  stevenblack-blocklist,
+}:
+
+stevenblack-blocklist.overrideAttrs (oldAttrs: {
+  pname = "${oldAttrs.pname}-ipv6";
+
+  postPatch = ''
+    # Add IPv6 hosts
+    process_hosts_file() {
+      local input_file="$1"
+      local tmpfile=$(mktemp)
+
+      awk '
+        /^#? ?0\.0\.0\.0/ {
+          ipv6 = $0
+          sub("0\\.0\\.0\\.0", "::", ipv6)
+          print $0
+          print ipv6
+          next
+        }
+        { print $0 }
+      ' "$input_file" > "$tmpfile"
+      mv "$tmpfile" "$input_file"
+    }
+    process_hosts_file "hosts"
+    for ext in alternates/*; do
+      process_hosts_file "$ext/hosts"
+    done
+  '';
+
+  meta.description = "${oldAttrs.meta.description} with IPv6 support";
+})
