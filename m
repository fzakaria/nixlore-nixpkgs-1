From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] authentik.outposts.proxy: init at 2024.12.1
Date: Tue, 10 Dec 2024 13:58:10 +0000
Message-ID: <363930.patch.813e4811fdcc@nixpkgs.nixlore.dev>
In-Reply-To: <363930@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930/commits/813e4811fdcce384123956a505bb310dbe2854ee
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/outposts.nix |  1 +
 pkgs/by-name/au/authentik/proxy.nix    | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/au/authentik/proxy.nix

diff --git a/pkgs/by-name/au/authentik/outposts.nix b/pkgs/by-name/au/authentik/outposts.nix
index f1d5181609ad..b251368a2869 100644
--- a/pkgs/by-name/au/authentik/outposts.nix
+++ b/pkgs/by-name/au/authentik/outposts.nix
@@ -1,5 +1,6 @@
 { callPackage }:
 {
   ldap = callPackage ./ldap.nix { };
+  proxy = callPackage ./proxy.nix { };
   radius = callPackage ./radius.nix { };
 }
diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
new file mode 100644
index 000000000000..a11adf539aa0
--- /dev/null
+++ b/pkgs/by-name/au/authentik/proxy.nix
@@ -0,0 +1,21 @@
+{
+  buildGoModule,
+  authentik,
+}:
+
+buildGoModule {
+  pname = "authentik-proxy-outpost";
+  inherit (authentik) version src;
+
+  vendorHash = "sha256-FyRTPs2xfostV2x03IjrxEYBSrsZwnuPn+oHyQq1Kq0=";
+
+  env.CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/proxy" ];
+
+  meta = authentik.meta // {
+    description = "Authentik proxy outpost which is used for HTTP reverse proxy authentication";
+    homepage = "https://goauthentik.io/docs/providers/proxy/";
+    mainProgram = "proxy";
+  };
+}
