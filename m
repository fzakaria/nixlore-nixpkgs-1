From: "Gaurav Juvekar" <gauravjuvekar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-rebuild: check FQDN for flake attribute
Date: Tue, 28 May 2024 02:33:42 +0000
Message-ID: <315234.patch.76f5b2525f3c@nixpkgs.nixlore.dev>
In-Reply-To: <315234@nixpkgs.nixlore.dev>
References: <315234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315234/commits/76f5b2525f3c7344d144b6bc4152f81966fb6ea8
X-GitHub-Login: gauravjuvekar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since nixpkgs commit 993baa587c4b82e791686f6ce711bcd4ee8ef933,
`networking.hostName` is not allowed to be a FQDN.

`networking.domain` instead can be used to set a dns domain name. This
value is exposed via /proc/sys/kernel/domainname.

If a flake attribute is missing, and domain name is set, use the full
'hostname.domainname' to construct a flake attribute.
---
 nixos/doc/manual/release-notes/rl-2411.section.md     | 4 ++++
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 8 +++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 1c3865b5f834..4ea29155d32c 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -93,6 +93,10 @@
   it is set, instead of the previous hardcoded default of
   `${networking.hostName}.${security.ipa.domain}`.
 
+- A missing flake attribute to `nixos-rebuild` (`nixos-rebuild --flake .`) will
+  default to using the full 'hostname.domainname' if domain name is set
+  (`hostname -d`).
+
 - The fcgiwrap module now allows multiple instances running as distinct users.
   The option `services.fgciwrap` now takes an attribute set of the
   configuration of each individual instance.
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 03b2dbfbeb66..98f8d466e59b 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -419,10 +419,16 @@ if [[ -n $flake ]]; then
     fi
     if [[ -z $flakeAttr ]]; then
         hostname="$(targetHostCmd cat /proc/sys/kernel/hostname)"
+        domainname="$(targetHostCmd cat /proc/sys/kernel/domainname)"
         if [[ -z $hostname ]]; then
             hostname=default
         fi
-        flakeAttr="nixosConfigurations.\"$hostname\""
+        if [[ -n $domainname ]]; then
+            fqdn="${hostname}.${domainname}"
+            flakeAttr="nixosConfigurations.\"$fqdn\""
+        else
+            flakeAttr="nixosConfigurations.\"$hostname\""
+        fi
     else
         flakeAttr="nixosConfigurations.\"$flakeAttr\""
     fi
