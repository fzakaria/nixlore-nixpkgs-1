From: "Will Leinweber" <will@bitfission.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] invidious: add patch to fix compile error
Date: Wed, 10 Apr 2024 18:31:12 +0000
Message-ID: <303173.patch.cf6ea4f75ec6@nixpkgs.nixlore.dev>
In-Reply-To: <303173@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173/commits/cf6ea4f75ec6eeecd1dcd805c0cb42bbeaee3e79
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/invidious/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/invidious/default.nix b/pkgs/servers/invidious/default.nix
index a52d431a1ce9..1a2d36e6a326 100644
--- a/pkgs/servers/invidious/default.nix
+++ b/pkgs/servers/invidious/default.nix
@@ -51,6 +51,13 @@ crystal.buildCrystalPackage rec {
       inherit (versions.invidious) commit date;
     in
     ''
+      # bugfix for crystal_1_12 Time::Span, can be removed when fixed upstream
+      substituteInPlace src/invidious/yt_backend/proxy.cr \
+        --replace-fail "opts[:dns_timeout] = @dns_timeout" "opts[:dns_timeout] = @dns_timeout.try(&.to_f)" \
+        --replace-fail "opts[:connect_timeout] = @connect_timeout" "opts[:connect_timeout] = @connect_timeout.try(&.to_f)" \
+        --replace-fail "opts[:read_timeout] = @read_timeout" "opts[:read_timeout] = @read_timeout.try(&.to_f)" \
+
+
       for d in ${videojs}/*; do ln -s "$d" assets/videojs; done
 
       # Use the version metadata from the derivation instead of using git at
