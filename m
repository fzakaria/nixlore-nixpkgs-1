From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xen: 4.19.1 -> 4.19.2
Date: Thu, 01 May 2025 22:45:43 +0000
Message-ID: <403478.patch.54bf1d566374@nixpkgs.nixlore.dev>
In-Reply-To: <403478@nixpkgs.nixlore.dev>
References: <403478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403478/commits/54bf1d566374a54e8dbced9e8524e5107e61df8d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we won't be upgrading to 4.20 due to the unresolved issues
regarding `xen.efi`, we'll track the 4.19 maintenance updates during
this release cycle.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/xe/xen/package.nix

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
new file mode 100644
index 000000000000..bf759f009630
--- /dev/null
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -0,0 +1,11 @@
+{
+  buildXenPackage,
+  python3Packages,
+}:
+
+buildXenPackage.override { inherit python3Packages; } {
+  pname = "xen";
+  version = "4.19.2";
+  rev = "f3362182e028119e5ca2ab37e5628b9fa6d21254";
+  hash = "sha256-c6LXYJ61umJb/r5/utwBWLAfy+tIvpK7QLjI3zKfr6Y=";
+}
