From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] authentik.outposts.proxy: init at 2024.8.3
Date: Wed, 02 Oct 2024 14:38:47 +0000
Message-ID: <345940.patch.697e7c67db6a@nixpkgs.nixlore.dev>
In-Reply-To: <345940@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940/commits/697e7c67db6aeb65bac8dddde9dd3a0bd3649a32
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
index 1757d4c22b21..2f6a2c07e741 100644
--- a/pkgs/by-name/au/authentik/outposts.nix
+++ b/pkgs/by-name/au/authentik/outposts.nix
@@ -2,4 +2,5 @@
 {
   ldap = callPackage ./ldap.nix { inherit authentik; };
   radius = callPackage ./radius.nix { inherit authentik; };
+  proxy = callPackage ./proxy.nix { inherit authentik; };
 }
diff --git a/pkgs/by-name/au/authentik/proxy.nix b/pkgs/by-name/au/authentik/proxy.nix
new file mode 100644
index 000000000000..c5f0ed921785
--- /dev/null
+++ b/pkgs/by-name/au/authentik/proxy.nix
@@ -0,0 +1,21 @@
+{
+  buildGo123Module,
+  authentik,
+}:
+
+buildGo123Module {
+  pname = "authentik-proxy-outpost";
+  inherit (authentik) version src;
+
+  vendorHash = "sha256-xaVEyG5fNGh/zmXkewve5V2q2W7u+hqo27GqabAV9H0=";
+
+  CGO_ENABLED = 0;
+
+  subPackages = [ "cmd/proxy" ];
+
+  meta = authentik.meta // {
+    description = "Authentik proxy outpost which is used for HTTP reverse proxy authentication";
+    homepage = "https://goauthentik.io/docs/providers/proxy/";
+    mainProgram = "proxy";
+  };
+}
