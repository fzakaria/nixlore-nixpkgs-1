From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.trino-python-client: 0.322.0 -> 0.323.0
Date: Mon, 31 Mar 2025 18:03:22 +0000
Message-ID: <394971.patch.aadad36aa2ec@nixpkgs.nixlore.dev>
In-Reply-To: <394971@nixpkgs.nixlore.dev>
References: <394971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394971/commits/aadad36aa2ec547026f06f2cb06228a29b2ededd
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Improve handling of query results containing `null` values for
  the error field.
  ([#512](https://github.com/trinodb/trino-python-client/pull/512))
* Fix accessing spooled segments on S3 when authentication to the
  Trino cluster is used.
  ([#525](https://github.com/trinodb/trino-python-client/pull/525))
* Simplify `segment` cursor API to make it easier to iterate over spooled
  segments.
  ([#525](https://github.com/trinodb/trino-python-client/pull/525))
---
 .../python-modules/trino-python-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
index df51c72de0e6..d307e43f4d87 100644
--- a/pkgs/development/python-modules/trino-python-client/default.nix
+++ b/pkgs/development/python-modules/trino-python-client/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "trino-python-client";
-  version = "0.322.0";
+  version = "0.323.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "trinodb";
     tag = version;
-    hash = "sha256-Hl88Keavyp1QBw67AFbevy/btzNs7UlsKQ93K02YgLM=";
+    hash = "sha256-Nr7p7x5cxxuPv2NUh1uMth97OQ+H2KBlu0SHVJ7Zu1M=";
   };
 
   nativeBuildInputs = [ setuptools ];
