From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dwarf-fortress: fix update script
Date: Mon, 05 May 2025 05:21:14 +0000
Message-ID: <404283.patch.9604640960b8@nixpkgs.nixlore.dev>
In-Reply-To: <404283@nixpkgs.nixlore.dev>
References: <404283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404283/commits/9604640960b855f97b5665b2dd3c418ec024a433
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging was not taking into account certain attributes that were not yet
computed.
---
 pkgs/games/dwarf-fortress/update.rb | 32 +++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/update.rb b/pkgs/games/dwarf-fortress/update.rb
index d722d7a4b326..ff051cad15cb 100755
--- a/pkgs/games/dwarf-fortress/update.rb
+++ b/pkgs/games/dwarf-fortress/update.rb
@@ -60,17 +60,17 @@ module Mergeable
     self.members.each do |member|
       if @@expensive && @@expensive.include?(member)
         # Already computed
-        hash[member] = self[member]
-      elsif self[member] && self[member].is_a?(Mergeable)
+        hash[member] = other[member] || self.send(member)
+      elsif self.send(member) && self.send(member).is_a?(Mergeable)
         # Merge it
-        hash[member] = self[member].merge(other[member])
-      elsif self[member] && self[member].is_a?(Hash)
-        hash[member] = Hash[other[member].map {
-          [_1, self[member][_1] && self[member][_1].is_a?(Mergeable) ? self[member][_1].merge(_2) : _2]
+        hash[member] = self.send(member).merge(other.send(member))
+      elsif self.send(member) && self.send(member).is_a?(Hash)
+        hash[member] = Hash[other.send(member).map {
+          [_1, self.send(member)[_1] && self.send(member)[_1].is_a?(Mergeable) ? self.send(member)[_1].merge(_2) : _2]
         }]
       else
         # Compute it
-        hash[member] = other[member]
+        hash[member] = other.send(member)
       end
     end
     self.class.new(**hash)
@@ -82,6 +82,18 @@ module Mergeable
     attrs.each {@@expensive << _1}
     self
   end
+
+  # Materializes this object.
+  def materialize!
+    self.members.each do |name|
+      member = self.send(name)
+      if member.respond_to?(:materialize!)
+        member.materialize!
+      end
+      self[name] = member
+    end
+    self
+  end
 end
 
 module Versionable
@@ -417,6 +429,9 @@ class DFWithHackVersions < Struct.new(:latest, :versions, keyword_init: true)
         self.versions[df_version.version] = DFWithHackVersion.new(df: df_version, hack: latest_dfhack_version)
       end
     end
+
+    self.materialize!
+    self
   end
 
   # Converts a hash to a DFWithHackVersions.
@@ -488,7 +503,8 @@ class Therapist < Struct.new(:version, :max_df_version, :git, keyword_init: true
     latest = self.class.latest
     self.version = latest.version
     self.max_df_version = latest.max_df_version
-    self.git = nil
+    self.git = latest.git
+    self.materialize!
     self
   end
 
