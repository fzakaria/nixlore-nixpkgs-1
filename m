From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb: mask Linux-only buildInputs on other platforms
Date: Sun, 28 Jan 2024 20:06:57 +0000
Message-ID: <284605.patch.0cfd256a8150@nixpkgs.nixlore.dev>
In-Reply-To: <284605@nixpkgs.nixlore.dev>
References: <284605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284605/commits/0cfd256a8150ebd938448784a78af9c6f1b1cc77
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/mongodb.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index f76236fc8be4..c37f06d5e8bd 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -97,14 +97,15 @@ in stdenv.mkDerivation rec {
     libpcap
     yaml-cpp
     openssl
-    net-snmp
     openldap
     pcre-cpp
     variants.python
     sasl
     snappy
     zlib
-  ] ++ lib.optionals stdenv.isDarwin [ Security CoreFoundation cctools ];
+  ] ++ lib.optionals stdenv.isDarwin [ Security CoreFoundation cctools ]
+  ++ lib.optionals stdenv.isLinux [ net-snmp ];
+
 
   # MongoDB keeps track of its build parameters, which tricks nix into
   # keeping dependencies to build inputs in the final output.
