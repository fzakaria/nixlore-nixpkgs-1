From: "Martin Madsen" <mj@factbird.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynamodb-local: init at 2.2.1 (2024-01-04)
Date: Sat, 06 Jan 2024 16:01:17 +0000
Message-ID: <279187.patch.c79db2ca8b57@nixpkgs.nixlore.dev>
In-Reply-To: <279187@nixpkgs.nixlore.dev>
References: <279187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279187/commits/c79db2ca8b57ffdfa1bd824a4aa21c8b7fc60008
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packaged releases are listed at https://s3-us-west-2.amazonaws.com/dynamodb-local/ stamped by date.

It's the S3 origin of the CloudFront distribution at d1ni2b6xgvw0s0.cloudfront.net.
---
 maintainers/maintainer-list.nix               |  6 ++
 pkgs/servers/nosql/dynamodb-local/default.nix | 58 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/servers/nosql/dynamodb-local/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5dc6add994ad..db460e8d1a14 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10493,6 +10493,12 @@
     githubId = 458783;
     name = "Martin Gammelsæter";
   };
+  martinjlowm = {
+    email = "martin@martinjlowm.dk";
+    github = "martinjlowm";
+    githubId = 110860;
+    name = "Martin Jesper Low Madsen";
+  };
   martinramm = {
     email = "martin-ramm@gmx.de";
     github = "MartinRamm";
diff --git a/pkgs/servers/nosql/dynamodb-local/default.nix b/pkgs/servers/nosql/dynamodb-local/default.nix
new file mode 100644
index 000000000000..4c040f8fe51c
--- /dev/null
+++ b/pkgs/servers/nosql/dynamodb-local/default.nix
@@ -0,0 +1,58 @@
+{ fetchzip
+, jdk_headless
+, jre_minimal
+, lib
+, makeWrapper
+, stdenv
+}:
+
+let
+  name = "dynamodb-local";
+
+  release = "2024-01-04";
+  version = "v2.x";
+
+  jre = jre_minimal.override {
+    modules = [
+      "java.logging"
+      "java.xml"
+      "java.desktop"
+      "java.management"
+    ];
+    jdk = jdk_headless;
+  };
+in
+stdenv.mkDerivation {
+  inherit name;
+
+  version = ''${version}-${release}'';
+
+  src = fetchzip {
+    url = "https://d1ni2b6xgvw0s0.cloudfront.net/${version}/dynamodb_local_${release}.zip";
+    hash = "sha256-Tpqbm7NeBrhptPeaegZFj+5WnUGTxw0ul5/Cv+QL6+c=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/
+    install -D $src -d $out
+
+    makeWrapper ${jre}/bin/java $out/bin/dynamodb-local \
+      --add-flags "-Djava.library.path=$out/DynamoDBLocal_lib" \
+      --add-flags "-jar $out/DynamoDBLocal.jar" \
+      --add-flags "-inMemory"
+  '';
+
+  meta = with lib; {
+    description = ''A local development version of Amazon DynamoDB (${release})'';
+    homepage = "https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/DynamoDBLocal.html";
+    license = {
+      fullName = "Amazon DynamoDB Local License Agreement";
+      url = "https://aws.amazon.com/dynamodb/dynamodblocallicense/";
+      free = false;
+    };
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ martinjlowm ];
+  };
+}
