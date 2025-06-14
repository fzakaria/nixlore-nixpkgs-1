From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/29] test
Date: Sat, 14 Jun 2025 02:01:01 +0000
Message-ID: <416571.patch.6dc91765bff6@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/6dc91765bff636e635d1de08bc7f670e7ea35bb4
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/proxy-ns.nix  | 37 +++++++++++++++++++
 pkgs/by-name/pr/proxy-ns/default.nix          | 24 ++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 nixos/modules/services/networking/proxy-ns.nix
 create mode 100644 pkgs/by-name/pr/proxy-ns/default.nix

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
new file mode 100644
index 000000000000..d944d157c37a
--- /dev/null
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -0,0 +1,37 @@
+{ config, lib, pkgs, ... }:
+let
+  mkConfig =
+    { tun_name
+    , tun_ip
+    , socks5_address
+    , username ? ""
+    , password ? ""
+    , fake_dns ? false
+    , fake_network ? ""
+    , dns_server ? ""
+    }@attrs: attrs // { _type = "option"; };
+
+  cfg = config.services.proxy-ns;
+
+  setting_path = pkgs.writeTextFile {
+    name = "config.json";
+    text = builtins.toJSON cfg.config;
+    destination = "/etc/config.json";
+  };
+
+in
+{
+  options.services.proxy-ns = {
+    enable = lib.mkEnableOption "proxy-ns";
+    #    config = mkConfig;
+    config = lib.mkOption { type = lib.type.path; };
+    package = lib.mkPackageOption pkgs "proxy-ns";
+  };
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [cfg.package];
+    security.wrapper.proxy-ns = {
+      source = "${cfg.package}/bin/proxy-ns";
+      capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
+    };
+  };
+}
diff --git a/pkgs/by-name/pr/proxy-ns/default.nix b/pkgs/by-name/pr/proxy-ns/default.nix
new file mode 100644
index 000000000000..027178dbd06b
--- /dev/null
+++ b/pkgs/by-name/pr/proxy-ns/default.nix
@@ -0,0 +1,24 @@
+#https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/build-support/go/module.nix
+{ buildGoModule, fetchFromGitHub, }:
+let
+  proxyns = buildGoModule rec {
+    name = "proxy-ns";
+    version = "2.2.2";
+    vendorHash = null;
+    src = fetchFromGitHub {
+      owner = "OkamiW";
+      repo = name;
+      rev = "v${version}";
+      hash = "";
+    };
+    ldflags = [ "-s" "-w" "-X main.SysConfDir=${placeholder "out"}" ];
+    GOFLAGS = [
+      "-buildvcs=false"
+      #"-trimpath" added by default by buildGoModule
+    ];
+    postInstall = ''
+      mkdir -p $out/etc/proxy-ns
+      '';
+  };
+in
+proxyns
