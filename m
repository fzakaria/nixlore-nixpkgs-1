From: "Maxwell Rupp" <gig@gignsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/28] nufetch-for-nixos-module: added patch file
Date: Wed, 28 May 2025 15:48:50 +0000
Message-ID: <411780.patch.de953db39e3a@nixpkgs.nixlore.dev>
In-Reply-To: <411780@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780/commits/de953db39e3a09de20cf28ae299de15bbb2836d3
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch file is neccecary for changing neofetch's default config
directory
---
 .../patches/neofetch-nixos-module.patch       | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch

diff --git a/pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch b/pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch
new file mode 100644
index 000000000000..d3b9f78f559f
--- /dev/null
+++ b/pkgs/by-name/nu/nufetch-for-nixos-module/patches/neofetch-nixos-module.patch
@@ -0,0 +1,26 @@
+--- b/neofetch	1969-12-31 19:00:01.000000000 -0500
++++ a/neofetch	2025-05-26 20:48:52.399560225 -0400
+@@ -4779,16 +4779,16 @@
+         err "Config: Sourced user config. (${config_file})"
+         return
+ 
+-    elif [[ -f "${XDG_CONFIG_HOME}/neofetch/config.conf" ]]; then
+-        source "${XDG_CONFIG_HOME}/neofetch/config.conf"
+-        err "Config: Sourced user config.    (${XDG_CONFIG_HOME}/neofetch/config.conf)"
++    elif [[ -f "/etc/nufetch.conf" ]]; then
++        source "/etc/nufetch.conf"
++        err "Config: Sourced user config.    (/etc/nufetch.conf)"
+ 
+-    elif [[ -f "${XDG_CONFIG_HOME}/neofetch/config" ]]; then
+-        source "${XDG_CONFIG_HOME}/neofetch/config"
+-        err "Config: Sourced user config.    (${XDG_CONFIG_HOME}/neofetch/config)"
++    elif [[ -f "/etc/nufetch" ]]; then
++        source "/etc/nufetch"
++        err "Config: Sourced user config.    (/etc/nufetch)"
+ 
+     elif [[ -z "$no_config" ]]; then
+-        config_file="${XDG_CONFIG_HOME}/neofetch/config.conf"
++        config_file="/etc/nufetch.conf"
+ 
+         # The config file doesn't exist, create it.
+         mkdir -p "${XDG_CONFIG_HOME}/neofetch/"
