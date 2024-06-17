From: "Chuang Zhu" <git@chuang.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ejabberd: 24.06 -> 24.07
Date: Mon, 17 Jun 2024 21:28:09 +0000
Message-ID: <320617.patch.8fefd4d61736@nixpkgs.nixlore.dev>
In-Reply-To: <320617@nixpkgs.nixlore.dev>
References: <320617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320617/commits/8fefd4d617366c10d5653516dd9a87b2910aa0ba
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xmpp/ejabberd/default.nix    |   4 +-
 pkgs/servers/xmpp/ejabberd/rebar-deps.nix | 153 +++++++++++-----------
 2 files changed, 76 insertions(+), 81 deletions(-)

diff --git a/pkgs/servers/xmpp/ejabberd/default.nix b/pkgs/servers/xmpp/ejabberd/default.nix
index c6e1d0bec3fe..d6dab1fef44b 100644
--- a/pkgs/servers/xmpp/ejabberd/default.nix
+++ b/pkgs/servers/xmpp/ejabberd/default.nix
@@ -95,7 +95,7 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "ejabberd";
-  version = "24.06";
+  version = "24.07";
 
   nativeBuildInputs = [
     makeWrapper
@@ -117,7 +117,7 @@ in stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://www.process-one.net/downloads/downloads-action.php?file=/${version}/ejabberd-${version}.tar.gz";
-    hash = "sha256-NO9WNw05vcmjxY13daZaLB1OjFLmqoDneoQ11BTdqB4=";
+    hash = "sha256-wPt0asuoGl20Hel8A5aMH2gaE7G2waiVtxguM4IMGNk=";
     # remember to update rebar-deps.nix
   };
 
diff --git a/pkgs/servers/xmpp/ejabberd/rebar-deps.nix b/pkgs/servers/xmpp/ejabberd/rebar-deps.nix
index 116647d563b3..db5899e27115 100644
--- a/pkgs/servers/xmpp/ejabberd/rebar-deps.nix
+++ b/pkgs/servers/xmpp/ejabberd/rebar-deps.nix
@@ -14,6 +14,16 @@ let
       };
       beamDeps = [ ];
     };
+    jiffy = builder {
+      name = "jiffy";
+      version = "1.1.2";
+      src = fetchHex {
+        pkg = "jiffy";
+        version = "1.1.2";
+        sha256 = "sha256-u2G8Qqcgu9M8sJpBDki7eaYQEsdMuLPnXybZiEhc84E=";
+      };
+      beamDeps = [ ];
+    };
     base64url = builder {
       name = "base64url";
       version = "1.0.1";
@@ -26,84 +36,81 @@ let
     };
     yconf = builder {
       name = "yconf";
-      version = "1.0.15";
+      version = "1.0.16";
       src = fetchHex {
         pkg = "yconf";
-        version = "1.0.15";
-        sha256 = "sha256-f/KrJNPJgzhCcWuaqqAaj5ZkGnaVy7cBsDRFxN7wERc=";
+        version = "1.0.16";
+        sha256 = "sha256-6UeBMnPzhxHHsuWo5KzJpRx7voVPdEo0X2AwCzhYbIk=";
       };
       beamDeps = [ fast_yaml ];
     };
     xmpp = builder {
       name = "xmpp";
-      version = "git";
-      src = fetchFromGitHub {
-        owner = "processone";
-        repo = "xmpp";
-        rev = "a1fb778bd385d832f913e564558152ea507dac37";
-        sha256 = "1k4rbn9nxb94md1amdi58svxmdr16iqka885ahn3nb1kl1q49g6d";
+      version = "1.8.3";
+      src = fetchHex {
+        pkg = "xmpp";
+        version = "1.8.3";
+        sha256 = "sha256-7XAGX5qJqBjc/0O3TAgMnn9PFBThBRvt23KA24Ca9xE=";
       };
       beamDeps = [ ezlib fast_tls fast_xml idna p1_utils stringprep ];
     };
     stun = builder {
       name = "stun";
-      version = "1.2.12";
+      version = "1.2.14";
       src = fetchHex {
         pkg = "stun";
-        version = "1.2.12";
-        sha256 = "sha256-ogVQMrbTONBFQUIAS8sS+vsMZKsfJz8dDGkj67yO3kA=";
+        version = "1.2.14";
+        sha256 = "sha256-4TSAext6jf/ZTmTu/uAOZce0BC89FOFvj0NWbSA3FYM=";
       };
       beamDeps = [ fast_tls p1_utils ];
     };
     stringprep = builder {
       name = "stringprep";
-      version = "1.0.29";
+      version = "1.0.30";
       src = fetchHex {
         pkg = "stringprep";
-        version = "1.0.29";
-        sha256 = "sha256-ko66MEwwBusVEhEOvXuH2xY7AIWaCTdaHkRmFSxsRio=";
+        version = "1.0.30";
+        sha256 = "sha256-9vybM4SgOHeDD4my84WAyvP0onRIpKMz1qjDl1wiC5o=";
       };
       beamDeps = [ p1_utils ];
     };
     sqlite3 = builder {
       name = "sqlite3";
-      version = "1.1.14";
+      version = "1.1.15";
       src = fetchHex {
         pkg = "sqlite3";
-        version = "1.1.14";
-        sha256 = "sha256-hQVLbKKXNDwVntZ5Skc/8sjuq9hUtv4C9xHAv9NzzoY=";
+        version = "1.1.15";
+        sha256 = "sha256-PAuk4TMiwq1J3k4t3SgxE2at3lS+ro26nZ44iPadKFc=";
       };
       beamDeps = [ ];
     };
     pkix = builder {
       name = "pkix";
-      version = "git";
-      src = fetchFromGitHub {
-        owner = "processone";
-        repo = "pkix";
-        rev = "03be27c7168449bdfeb8c5b6cc0f800f71f8cfe9";
-        sha256 = "0m83jjdvs37989qf8hami1g9sq2j1wx0idj75l68610viqxx5f93";
+      version = "1.0.10";
+      src = fetchHex {
+        pkg = "pkix";
+        version = "1.0.10";
+        sha256 = "sha256-4CFk+DCUyxJMQbGrKJiKYV1Uua3DhXXwDxmll6OsXQ4=";
       };
       beamDeps = [ ];
     };
     p1_utils = builder {
       name = "p1_utils";
-      version = "1.0.25";
+      version = "1.0.26";
       src = fetchHex {
         pkg = "p1_utils";
-        version = "1.0.25";
-        sha256 = "sha256-khkhRCjyxuXTGH/465qHg2lcJCdCC+miWYQOB62jKEc=";
+        version = "1.0.26";
+        sha256 = "sha256-0DeejBFWuYvWT4Epwd4CL8yk8v23SGznO/DtLDN2sEw=";
       };
       beamDeps = [ ];
     };
     p1_pgsql = builder {
       name = "p1_pgsql";
-      version = "git";
-      src = fetchFromGitHub {
-        owner = "processone";
-        repo = "p1_pgsql";
-        rev = "fe0bb2a2a2ae21cd9fc48b81520cfce508520a56";
-        sha256 = "0cn36n6sjfirgpl3lflsa1k1awhvynjshvvkq9h801rpg3gvwcnj";
+      version = "1.1.27";
+      src = fetchHex {
+        pkg = "p1_pgsql";
+        version = "1.1.27";
+        sha256 = "sha256-jk0adgLLaHgOVdidxamy4arKP08e49GiXy+MPSNk/7k=";
       };
       beamDeps = [ xmpp ];
     };
@@ -119,33 +126,31 @@ let
     };
     p1_mysql = builder {
       name = "p1_mysql";
-      version = "git";
-      src = fetchFromGitHub {
-        owner = "processone";
-        repo = "p1_mysql";
-        rev = "0dccb755a60cda61d41e7b092b344d38d1ebc802";
-        sha256 = "0pdggllh9y9k57hykyi0l4zbq2w5d1c7lw8077q6jfajs80p6ajm";
+      version = "1.0.24";
+      src = fetchHex {
+        pkg = "p1_mysql";
+        version = "1.0.24";
+        sha256 = "sha256-8FiGX2Qlf1B6LGpa/zabE3XbyzCz1CWNrU8bPq/7ZV8=";
       };
       beamDeps = [ ];
     };
     p1_acme = builder {
       name = "p1_acme";
-      version = "git";
-      src = fetchFromGitHub {
-        owner = "processone";
-        repo = "p1_acme";
-        rev = "176b4a8c67627c3229fbea3c05d82a5d567e6e49";
-        sha256 = "1g30sc2rzfrkh5c7771z7nl79w3shq8faag437q3ca7k1jjwqf19";
+      version = "1.0.23";
+      src = fetchHex {
+        pkg = "p1_acme";
+        version = "1.0.23";
+        sha256 = "sha256-jOGW8m49IuoQt4CRIpUEZYeMEn+Adn4yUgeu1+jQ3Vk=";
       };
       beamDeps = [ base64url idna jiffy jose yconf ];
     };
     mqtree = builder {
       name = "mqtree";
-      version = "1.0.16";
+      version = "1.0.17";
       src = fetchHex {
         pkg = "mqtree";
-        version = "1.0.16";
-        sha256 = "sha256-yH0clVddtlrym3lcnao77UP1wb+EByp0RpZZvPU1lOs=";
+        version = "1.0.17";
+        sha256 = "sha256-X+i3z4+8R4PQ/OuUZUrCu/MkKljNA5fSSd7YrgIb4qM=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -169,16 +174,6 @@ let
       };
       beamDeps = [ ];
     };
-    jiffy = builder {
-      name = "jiffy";
-      version = "1.1.1";
-      src = fetchHex {
-        pkg = "jiffy";
-        version = "1.1.1";
-        sha256 = "sha256-YuHwWBw8GcM6clx4HfqIQQ2L/xu6/DiFolUihrR4XEw=";
-      };
-      beamDeps = [ ];
-    };
     idna = builder {
       name = "idna";
       version = "6.1.1";
@@ -191,51 +186,51 @@ let
     };
     fast_yaml = builder {
       name = "fast_yaml";
-      version = "1.0.36";
+      version = "1.0.37";
       src = fetchHex {
         pkg = "fast_yaml";
-        version = "1.0.36";
-        sha256 = "sha256-Gr6PdY/CqGsI7f+Au8aHz9QevBQSz+wO9KCs/NAyBS8=";
+        version = "1.0.37";
+        sha256 = "sha256-jehochv34hckFPfTFI7eDzySK0lkVc1iXdXEQpUVp2k=";
       };
       beamDeps = [ p1_utils ];
     };
     fast_xml = builder {
       name = "fast_xml";
-      version = "1.1.51";
+      version = "1.1.52";
       src = fetchHex {
         pkg = "fast_xml";
-        version = "1.1.51";
-        sha256 = "sha256-f85Bt9GkukOKLXoIjavnSjygc58a8qvLd+Ytr0PgQJo=";
+        version = "1.1.52";
+        sha256 = "sha256-eVGSOQ4G0rZQFqaZC7+lcn9KJtKRSAixw8mjLu3NG/0=";
       };
       beamDeps = [ p1_utils ];
     };
     fast_tls = builder {
       name = "fast_tls";
-      version = "1.1.19";
+      version = "1.1.21";
       src = fetchHex {
         pkg = "fast_tls";
-        version = "1.1.19";
-        sha256 = "sha256-2zQyLIeC1MUTnMuAcJ2OyMOAibRCYu3QwvZgrElb04k=";
+        version = "1.1.21";
+        sha256 = "sha256-ExVCkTk3Al5IzYCqgfADWWhtVQG3ViHnICaoe1IpUFs=";
       };
       beamDeps = [ p1_utils ];
     };
     ezlib = builder {
       name = "ezlib";
-      version = "1.0.12";
+      version = "1.0.13";
       src = fetchHex {
         pkg = "ezlib";
-        version = "1.0.12";
-        sha256 = "sha256-MOlDVftCJgqrbhJYLLDFa/IzUV5lXIrq9Idg51YeTrs=";
+        version = "1.0.13";
+        sha256 = "sha256-nuYqs/jtVaD9EalWn8uORYaD+VV1QXJyGSsGnwkqv7s=";
       };
       beamDeps = [ p1_utils ];
     };
     esip = builder {
       name = "esip";
-      version = "1.0.52";
+      version = "1.0.54";
       src = fetchHex {
         pkg = "esip";
-        version = "1.0.52";
-        sha256 = "sha256-bwAWU5WQBQCqJizgKXFi2Tkxx4wUZNif0O3G49a8AR8=";
+        version = "1.0.54";
+        sha256 = "sha256-gYevgZ1yWc2t2vaXJsI572BMmwsCmKXy0+aHv14iN+4=";
       };
       beamDeps = [ fast_tls p1_utils stun ];
     };
@@ -261,21 +256,21 @@ let
     };
     eimp = builder {
       name = "eimp";
-      version = "1.0.22";
+      version = "1.0.23";
       src = fetchHex {
         pkg = "eimp";
-        version = "1.0.22";
-        sha256 = "sha256-s7n/sdml9KK6iKxBioGRZJMtmp06L8PTLKM4zoVcQ5I=";
+        version = "1.0.23";
+        sha256 = "sha256-kHx4ACPLKJPk/Evb5qTwLDVZE4Yqxn8OzCZgXoFrYoo=";
       };
       beamDeps = [ p1_utils ];
     };
     cache_tab = builder {
       name = "cache_tab";
-      version = "1.0.30";
+      version = "1.0.31";
       src = fetchHex {
         pkg = "cache_tab";
-        version = "1.0.30";
-        sha256 = "sha256-bYpeANj4TEJidwam2+2wLjTVhJXz7WGTXIR1ygUxzaA=";
+        version = "1.0.31";
+        sha256 = "sha256-hYK2CkoJskfvhjVbqeB/zp4R7cA0WndckXH5cccrY1E=";
       };
       beamDeps = [ p1_utils ];
     };
