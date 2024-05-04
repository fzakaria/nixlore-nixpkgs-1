From: "Ganga Ram" <Ganga.Ram@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suricata: resolve runtimme dependency
Date: Sat, 04 May 2024 05:31:45 +0000
Message-ID: <308984.patch.3c5119e3b4b0@nixpkgs.nixlore.dev>
In-Reply-To: <308984@nixpkgs.nixlore.dev>
References: <308984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308984/commits/3c5119e3b4b0372d1d938af0ac631092dc460880
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python pyyaml package added to resolve runtime dependency of
suricata-update

Signed-off-by: Ganga Ram <Ganga.Ram@tii.ae>
---
 pkgs/applications/networking/ids/suricata/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
index 5789e29263fc..7661ec3cfbbe 100644
--- a/pkgs/applications/networking/ids/suricata/default.nix
+++ b/pkgs/applications/networking/ids/suricata/default.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation rec {
   ++ lib.optionals rustSupport [ rustc cargo ]
   ;
 
+  propagatedBuildInputs = with python.pkgs; [
+    pyyaml
+  ];
+
   buildInputs = [
     elfutils
     jansson
