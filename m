From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] (IN PROGRESS) settings restructuration
Date: Wed, 29 Jan 2025 19:59:01 +0000
Message-ID: <377801.patch.f369e77eed46@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/f369e77eed464bbbc2f7d86f4adfa170defd2743
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pdns-recursor.nix     | 381 +++++++++---------
 1 file changed, 195 insertions(+), 186 deletions(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 3ea45d4317a2..225429b96c6a 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -18,203 +18,210 @@ in
   options.services.pdns-recursor = {
     enable = mkEnableOption "PowerDNS Recursor, a recursive DNS server";
 
-    carbon = mkOption {
+    settings = mkOption {
       type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
-
-    dnssec = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
         options = {
-          validation = mkOption {
-            type = types.enum [
-              "off"
-              "process-no-validate"
-              "process"
-              "log-fail"
-              "validate"
-            ];
-            default = "validate";
-            description = ''
-              Controls the level of DNSSEC processing done by the PowerDNS Recursor.
-              See https://doc.powerdns.com/md/recursor/dnssec/ for a detailed explanation.
-            '';
-          };
-        };
-      };
-    };
 
-    ecs = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
-
-    incoming = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-        options = {
-          allow_from = mkOption {
-            type = types.listOf types.str;
-            default = [
-              "127.0.0.0/8"
-              "10.0.0.0/8"
-              "100.64.0.0/10"
-              "169.254.0.0/16"
-              "192.168.0.0/16"
-              "172.16.0.0/12"
-              "::1/128"
-              "fc00::/7"
-              "fe80::/10"
-            ];
-            example = [
-              "0.0.0.0/0"
-              "::/0"
-            ];
-            description = ''
-              IP address ranges of clients allowed to make DNS queries.
-            '';
+          carbon = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+            };
           };
 
-          listen = mkOption {
-            type = listOf types.str;
-            default = [
-              "::"
-              "0.0.0.0"
-            ];
-            description = ''
-              IP addresses Recursor DNS server will bind to.
-            '';
+          dnssec = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+              options = {
+                validation = mkOption {
+                  type = types.enum [
+                    "off"
+                    "process-no-validate"
+                    "process"
+                    "log-fail"
+                    "validate"
+                  ];
+                  default = "validate";
+                  description = ''
+                    Controls the level of DNSSEC processing done by the PowerDNS Recursor.
+                    See https://doc.powerdns.com/md/recursor/dnssec/ for a detailed explanation.
+                  '';
+                };
+              };
+            };
           };
 
-          port = mkOption {
-            type = types.port;
-            default = 53;
-            description = ''
-              Port number Recursor DNS server will bind to.
-            '';
+          ecs = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+            };
           };
-        };
-      };
-    };
-
-    logging = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
-
-    nod = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
-
-    outgoing = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
-
-    packetcache = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
 
-    recordcache = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
+          incoming = mkOption {
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+              options = {
+                allow_from = mkOption {
+                  type = types.listOf types.str;
+                  default = [
+                    "127.0.0.0/8"
+                    "10.0.0.0/8"
+                    "100.64.0.0/10"
+                    "169.254.0.0/16"
+                    "192.168.0.0/16"
+                    "172.16.0.0/12"
+                    "::1/128"
+                    "fc00::/7"
+                    "fe80::/10"
+                  ];
+                  example = [
+                    "0.0.0.0/0"
+                    "::/0"
+                  ];
+                  description = ''
+                    IP address ranges of clients allowed to make DNS queries.
+                  '';
+                };
+
+                listen = mkOption {
+                  type = listOf types.str;
+                  default = [
+                    "::"
+                    "0.0.0.0"
+                  ];
+                  description = ''
+                    IP addresses Recursor DNS server will bind to.
+                  '';
+                };
+
+                port = mkOption {
+                  type = types.port;
+                  default = 53;
+                  description = ''
+                    Port number Recursor DNS server will bind to.
+                  '';
+                };
+              };
+            };
 
-    recursor = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-        options = {
-          export_etc_hosts = mkOption {
-            type = types.bool;
-            default = false;
-            description = ''
-              Whether to export names and IP addresses defined in /etc/hosts.
-            '';
-          };
+            logging = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+              };
+            };
 
-          forward_zones = mkOption {
-            type = types.attrs;
-            default = { };
-            description = ''
-              DNS zones to be forwarded to other authoritative servers.
-            '';
-          };
+            nod = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+              };
+            };
 
-          forward_zones_recurse = mkOption {
-            type = types.attrs;
-            example = {
-              eth = "[::1]:5353";
+            outgoing = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+              };
             };
-            default = { };
-            description = ''
-              DNS zones to be forwarded to other recursive servers.
-            '';
-          };
 
-          serve_rfc1918 = mkOption {
-            type = types.bool;
-            default = true;
-            description = ''
-              Whether to directly resolve the RFC1918 reverse-mapping domains:
-              `10.in-addr.arpa`,
-              `168.192.in-addr.arpa`,
-              `16-31.172.in-addr.arpa`
-              This saves load on the AS112 servers.
-            '';
-          };
-        };
-      };
-    };
+            packetcache = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+              };
+            };
 
-    snmp = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-      };
-    };
+            recordcache = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+              };
+            };
 
-    webservice = mkOption {
-      type = types.submodule {
-        freeformType = settingsFormat.type;
-        options = {
-          address = mkOption {
-            type = types.str;
-            default = "0.0.0.0";
-            description = ''
-              IP address Recursor REST API server will bind to.
-            '';
-          };
+            recursor = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+                options = {
+                  export_etc_hosts = mkOption {
+                    type = types.bool;
+                    default = false;
+                    description = ''
+                      Whether to export names and IP addresses defined in /etc/hosts.
+                    '';
+                  };
+
+                  forward_zones = mkOption {
+                    type = types.attrs;
+                    default = { };
+                    description = ''
+                      DNS zones to be forwarded to other authoritative servers.
+                    '';
+                  };
+
+                  forward_zones_recurse = mkOption {
+                    type = types.attrs;
+                    example = {
+                      eth = "[::1]:5353";
+                    };
+                    default = { };
+                    description = ''
+                      DNS zones to be forwarded to other recursive servers.
+                    '';
+                  };
+
+                  serve_rfc1918 = mkOption {
+                    type = types.bool;
+                    default = true;
+                    description = ''
+                      Whether to directly resolve the RFC1918 reverse-mapping domains:
+                      `10.in-addr.arpa`,
+                      `168.192.in-addr.arpa`,
+                      `16-31.172.in-addr.arpa`
+                      This saves load on the AS112 servers.
+                    '';
+                  };
+                };
+              };
+            };
 
-          port = mkOption {
-            type = types.port;
-            default = 8082;
-            description = ''
-              Port number Recursor REST API server will bind to.
-            '';
-          };
+            snmp = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+              };
+            };
 
-          allow_from = mkOption {
-            type = types.listOf types.str;
-            default = [
-              "127.0.0.1"
-              "::1"
-            ];
-            example = [
-              "0.0.0.0/0"
-              "::/0"
-            ];
-            description = ''
-              IP address ranges of clients allowed to make API requests.
-            '';
+            webservice = mkOption {
+              type = types.submodule {
+                freeformType = settingsFormat.type;
+                options = {
+                  address = mkOption {
+                    type = types.str;
+                    default = "0.0.0.0";
+                    description = ''
+                      IP address Recursor REST API server will bind to.
+                    '';
+                  };
+
+                  port = mkOption {
+                    type = types.port;
+                    default = 8082;
+                    description = ''
+                      Port number Recursor REST API server will bind to.
+                    '';
+                  };
+
+                  allow_from = mkOption {
+                    type = types.listOf types.str;
+                    default = [
+                      "127.0.0.1"
+                      "::1"
+                    ];
+                    example = [
+                      "0.0.0.0/0"
+                      "::/0"
+                    ];
+                    description = ''
+                      IP address ranges of clients allowed to make API requests.
+                    '';
+                  };
+                };
+              };
+            };
           };
         };
       };
@@ -235,13 +242,15 @@ in
     environment.etc."pdns-recursor".source = configFile;
 
     services.pdns-recursor.settings = mkDefault {
-      logging = {
-        disable_syslog = true;
-        timestamp = false;
-      };
-      recursor = {
-        lua_config_file = pkgs.writeText "recursor.lua" cfg.luaConfig;
-        write_pid = false;
+      settings = {
+        logging = {
+          disable_syslog = true;
+          timestamp = false;
+        };
+        recursor = {
+          lua_config_file = pkgs.writeText "recursor.lua" cfg.luaConfig;
+          write_pid = false;
+        };
       };
     };
 
