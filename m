From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libvirtd: assert no resolved for NSS modules
Date: Tue, 25 Jun 2024 01:55:16 +0000
Message-ID: <322309.patch.856582b06c30@nixpkgs.nixlore.dev>
In-Reply-To: <322309@nixpkgs.nixlore.dev>
References: <322309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322309/commits/856582b06c307b5171c2cac04bb30ccda8df650b
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `services.resolved.enable` is set to `true`,
`resolve [!UNAVAIL=return]` is added to `system.nssDatabases.hosts`
with high priority (501), which prevents lower-priority NSS modules
from running under most circumstances.

This assertion will prevent such a configuration. I don't think there is
anything better for us to do here, and it is probable that there is or
will be a better way to get similar functionality with resolved at some
point. In the meantime, users can manually configure the NSS modules
with a higher priority if desired.

Resolves #322022.
---
 nixos/modules/virtualisation/libvirtd.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
index 226ece817670..f0869bd4cb82 100644
--- a/nixos/modules/virtualisation/libvirtd.nix
+++ b/nixos/modules/virtualisation/libvirtd.nix
@@ -351,6 +351,20 @@ in
         assertion = config.security.polkit.enable;
         message = "The libvirtd module currently requires Polkit to be enabled ('security.polkit.enable = true').";
       }
+      {
+        assertion = (!cfg.nss.enable && !cfg.nss.enableGuest) || !config.services.resolved.enable;
+        message = ''
+          The resolved resolver is enabled, which takes priority over other NSS modules. The libvirt NSS modules will be
+          skipped when resolved is enabled. Either disable resolved by setting the option `services.resolved.enable` to
+          `false`, or disable the libvirt NSS modules by setting the options `virtualization.libvirtd.nss.enable` and
+          `virtualization.libvirtd.nss.enableGuest` to `false`.
+
+          It is possible to add the libvirt NSS modules manually at a higher priority, if desired:
+
+              system.nssModules = [ config.virtualisation.libvirtd.package ];
+              system.nssDatabases.hosts = lib.mkBefore [ "libvirt libvirt_guest" ];
+        '';
+      }
     ];
 
     environment = {
