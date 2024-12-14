From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nbxplorer: 2.5.7 -> 2.5.16
Date: Sat, 14 Dec 2024 00:34:10 +0000
Message-ID: <365068.patch.3636a2f7e0c8@nixpkgs.nixlore.dev>
In-Reply-To: <365068@nixpkgs.nixlore.dev>
References: <365068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365068/commits/3636a2f7e0c8b438d77ec70d81f283e1eb6f1edc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6ed1480b71e7d1f3dfbc60190e1f82b5f8266e98)
---
 pkgs/by-name/nb/nbxplorer/deps.nix    | 125 ++++++++++++++++++--------
 pkgs/by-name/nb/nbxplorer/package.nix |   4 +-
 2 files changed, 92 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/nb/nbxplorer/deps.nix b/pkgs/by-name/nb/nbxplorer/deps.nix
index 1b8747df04f9..757e3daea97f 100644
--- a/pkgs/by-name/nb/nbxplorer/deps.nix
+++ b/pkgs/by-name/nb/nbxplorer/deps.nix
@@ -10,13 +10,13 @@
   })
   (fetchNuGet {
     pname = "Microsoft.AspNetCore.JsonPatch";
-    version = "8.0.5";
-    hash = "sha256-i5VzC7peTKTiwjoqzlUFysyu7oUxBtf3bG/BZ6QYs/A=";
+    version = "8.0.11";
+    hash = "sha256-7n0O/CWYMjWyicwPZgUUh+YTmdNNZA02rWhBHAzPDPU=";
   })
   (fetchNuGet {
     pname = "Microsoft.AspNetCore.Mvc.NewtonsoftJson";
-    version = "8.0.5";
-    hash = "sha256-8GX1oDCmWiX3t/gwpn2fVl3Pw3DdXgWru5refK8w+aw=";
+    version = "8.0.11";
+    hash = "sha256-oaSZize0xvrX1qf45gjMmXHipD21tBGTp2pkr7ReS5U=";
   })
   (fetchNuGet {
     pname = "Microsoft.Azure.Amqp";
@@ -170,13 +170,13 @@
   })
   (fetchNuGet {
     pname = "NBitcoin";
-    version = "7.0.37";
-    hash = "sha256-RclQZgot+Y8PZi9JEX7tgUJinkIBXs1Qgf4vGR2y4rc=";
+    version = "7.0.46";
+    hash = "sha256-c5KHQ/TYGBTMoKKKo7XYR8r7VTJlaU0ZW6KqWRMjh2Y=";
   })
   (fetchNuGet {
     pname = "NBitcoin.Altcoins";
-    version = "3.0.24";
-    hash = "sha256-MGxIuYtWPgSYj5JCMmZfP7u04ki/UpeN1+//gU6RsdI=";
+    version = "3.0.31";
+    hash = "sha256-Mtaqj8Fl8jxeOBXz66fjZQKZ/yg6pARJKJTFW0V/wDA=";
   })
   (fetchNuGet {
     pname = "NETStandard.Library";
@@ -220,14 +220,19 @@
   })
   (fetchNuGet {
     pname = "Npgsql";
-    version = "8.0.3";
-    hash = "sha256-weBGo/IXKI5ufixBCuWG7OqDSyIqvGV07oxrG0XnQIQ=";
+    version = "8.0.6";
+    hash = "sha256-HebK3NmiuFvq6KfjNwpUs6B/RqA5Uwl9QzTRfaOrK34=";
   })
   (fetchNuGet {
     pname = "RabbitMQ.Client";
     version = "5.1.2";
     hash = "sha256-reYeBKsqfrdZZ4Nq4dsqLo1GNtcT2A0VuOIHtW3ttqQ=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Collections";
+    version = "4.0.11";
+    hash = "sha256-4L3fXzSgw8UaCTvdb3cEyihka3K8JHBz/Ujsx0JdhPQ=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Collections";
     version = "4.3.0";
@@ -238,11 +243,21 @@
     version = "4.3.0";
     hash = "sha256-8yLKFt2wQxkEf7fNfzB+cPUCjYn2qbqNgQ1+EeY2h/I=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Diagnostics.Tracing";
+    version = "4.1.0";
+    hash = "sha256-+PJZWFl6hkqryCerWVtbG+ppIGvZf2l6fu2HWyGqMRA=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Diagnostics.Tracing";
     version = "4.3.0";
     hash = "sha256-dsmTLGvt8HqRkDWP8iKVXJCS+akAzENGXKPV18W2RgI=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Globalization";
+    version = "4.0.11";
+    hash = "sha256-BgmoUM3WsMUCjtO9KmtjPKsjYRAEVjp74KvEa8zNgAg=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Globalization";
     version = "4.3.0";
@@ -253,11 +268,21 @@
     version = "4.3.0";
     hash = "sha256-AYh39tgXJVFu8aLi9Y/4rK8yWMaza4S4eaxjfcuEEL4=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.IO";
+    version = "4.1.0";
+    hash = "sha256-ZbG7B6GOO90k/prj/Z60UGloQUrBepsvmlPQGuV0Wk0=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.IO";
     version = "4.3.0";
     hash = "sha256-vej7ySRhyvM3pYh/ITMdC25ivSd0WLZAaIQbYj/6HVE=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Reflection";
+    version = "4.1.0";
+    hash = "sha256-BtdDCQLHDdAgO9qhwE0JBuUqFKc7l9On8p+VlgrQbBo=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Reflection";
     version = "4.3.0";
@@ -268,31 +293,61 @@
     version = "4.3.0";
     hash = "sha256-Y2AnhOcJwJVYv7Rp6Jz6ma0fpITFqJW+8rsw106K2X8=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Reflection.Primitives";
+    version = "4.0.1";
+    hash = "sha256-H2ZzRIWLN6FbSh8+q4OXqhssn3nGRnv7/NiV3OO+uf8=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Reflection.Primitives";
     version = "4.3.0";
     hash = "sha256-LkPXtiDQM3BcdYkAm5uSNOiz3uF4J45qpxn5aBiqNXQ=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Resources.ResourceManager";
+    version = "4.0.1";
+    hash = "sha256-eZasny65yEQESxMJHOBaqJQzlrd8CIOIc1ks6+HRr8o=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Resources.ResourceManager";
     version = "4.3.0";
     hash = "sha256-9EvnmZslLgLLhJ00o5MWaPuJQlbUFcUF8itGQNVkcQ4=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Runtime";
+    version = "4.1.0";
+    hash = "sha256-FZC+BNSzSkN3rObLJJAqwW/vNnJ+PiwdvNNufuISWVY=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Runtime";
     version = "4.3.0";
     hash = "sha256-qwhNXBaJ1DtDkuRacgHwnZmOZ1u9q7N8j0cWOLYOELM=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Runtime.Handles";
+    version = "4.0.1";
+    hash = "sha256-WlmU4OzK6IpszOCuEb5pdh4dwpkuoBQTYRuT4SF+XM8=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Runtime.Handles";
     version = "4.3.0";
     hash = "sha256-PQRACwnSUuxgVySO1840KvqCC9F8iI9iTzxNW0RcBS4=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Runtime.InteropServices";
+    version = "4.1.0";
+    hash = "sha256-H9FNiCk+Qrm+15K+Rje+wnQxwUmkVx60x+FWBoGLqD4=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Runtime.InteropServices";
     version = "4.3.0";
     hash = "sha256-Kaw5PnLYIiqWbsoF3VKJhy7pkpoGsUwn4ZDCKscbbzA=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Text.Encoding";
+    version = "4.0.11";
+    hash = "sha256-pyaH3Lcuv/pEM9NSFWlLcljav/Ksnwwk7cjPEH99m1Q=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Text.Encoding";
     version = "4.3.0";
@@ -303,6 +358,11 @@
     version = "4.3.0";
     hash = "sha256-6MYj0RmLh4EVqMtO/MRqBi0HOn5iG4x9JimgCCJ+EFM=";
   })
+  (fetchNuGet {
+    pname = "runtime.any.System.Threading.Tasks";
+    version = "4.0.11";
+    hash = "sha256-c/8eunlNexFpzZ+GvNF0p1hi5Xo0VPo7LnkhjRO47eM=";
+  })
   (fetchNuGet {
     pname = "runtime.any.System.Threading.Tasks";
     version = "4.3.0";
@@ -353,11 +413,6 @@
     version = "4.3.0";
     hash = "sha256-c556PyheRwpYhweBjSfIwEyZHnAUB8jWioyKEcp/2dg=";
   })
-  (fetchNuGet {
-    pname = "runtime.native.System.Net.Security";
-    version = "4.3.0";
-    hash = "sha256-I8vYld/7WtU2/rrD4XfSRgpO/DY3qXghG14VQjiU2DY=";
-  })
   (fetchNuGet {
     pname = "runtime.native.System.Security.Cryptography";
     version = "4.0.0";
@@ -423,6 +478,11 @@
     version = "4.3.0";
     hash = "sha256-AHkdKShTRHttqfMjmi+lPpTuCrM5vd/WRy6Kbtie190=";
   })
+  (fetchNuGet {
+    pname = "runtime.unix.System.Diagnostics.Debug";
+    version = "4.0.11";
+    hash = "sha256-TTzJP6sR0/mDbbU3+ySnt9LVEcPPLfiAzxnfTaJazRY=";
+  })
   (fetchNuGet {
     pname = "runtime.unix.System.Diagnostics.Debug";
     version = "4.3.0";
@@ -443,11 +503,21 @@
     version = "4.3.0";
     hash = "sha256-IvgOeA2JuBjKl5yAVGjPYMPDzs9phb3KANs95H9v1w4=";
   })
+  (fetchNuGet {
+    pname = "runtime.unix.System.Private.Uri";
+    version = "4.0.1";
+    hash = "sha256-1Q50COfWkU4/y9eBWj0jPDp3qvy19vRCZnDKQthrhUU=";
+  })
   (fetchNuGet {
     pname = "runtime.unix.System.Private.Uri";
     version = "4.3.0";
     hash = "sha256-c5tXWhE/fYbJVl9rXs0uHh3pTsg44YD1dJvyOA0WoMs=";
   })
+  (fetchNuGet {
+    pname = "runtime.unix.System.Runtime.Extensions";
+    version = "4.1.0";
+    hash = "sha256-xB8TkAadhz7gi8Ag3+uYtLdfjtxO8dCLrd/FzU7jLHQ=";
+  })
   (fetchNuGet {
     pname = "runtime.unix.System.Runtime.Extensions";
     version = "4.3.0";
@@ -658,11 +728,6 @@
     version = "4.3.0";
     hash = "sha256-MY7Z6vOtFMbEKaLW9nOSZeAjcWpwCtdO7/W1mkGZBzE=";
   })
-  (fetchNuGet {
-    pname = "System.Net.Security";
-    version = "4.3.0";
-    hash = "sha256-B7laE1z1+ldbo6JkjlDjZynG5JiMZ/3uNHPHMP6LRak=";
-  })
   (fetchNuGet {
     pname = "System.Net.Sockets";
     version = "4.3.0";
@@ -673,31 +738,16 @@
     version = "4.0.1";
     hash = "sha256-uJSV6kmL+V/9/ot1LhHXGCd8Ndcu6zk+AJ8wgGS/fYE=";
   })
-  (fetchNuGet {
-    pname = "System.Net.WebHeaderCollection";
-    version = "4.3.0";
-    hash = "sha256-wpRP3D/2YjpFmqU7Q42L/+/hChEVMlwU1sjysGVrQ1c=";
-  })
   (fetchNuGet {
     pname = "System.Net.WebSockets";
     version = "4.0.0";
     hash = "sha256-YhLVuTPyEiHAjdBMHyIobGpysDbAtgZNDX2Q2xKGTRI=";
   })
-  (fetchNuGet {
-    pname = "System.Net.WebSockets";
-    version = "4.3.0";
-    hash = "sha256-l3h3cF1cCC9zMhWLKSDnZBZvFADUd0Afe2+iAwBA0r0=";
-  })
   (fetchNuGet {
     pname = "System.Net.WebSockets.Client";
     version = "4.0.2";
     hash = "sha256-miyjFY0E49/rtWDOF7QR26jJlYn3WRiQQOonSBJMFV0=";
   })
-  (fetchNuGet {
-    pname = "System.Net.WebSockets.Client";
-    version = "4.3.2";
-    hash = "sha256-MwNKwIIpBJhC4Na6EYWMmVyPCa064Yp1aL0opx1FfoA=";
-  })
   (fetchNuGet {
     pname = "System.ObjectModel";
     version = "4.3.0";
@@ -713,6 +763,11 @@
     version = "4.3.0";
     hash = "sha256-vNlHUKkaFvhiVnTY0JNsNT5E6TW9CFRzTqVcufGN0hk=";
   })
+  (fetchNuGet {
+    pname = "System.Private.Uri";
+    version = "4.0.1";
+    hash = "sha256-MjVaZHx8DUFnVUxOEEaU9GxF6EyEXbcuI1V7yRXEp0w=";
+  })
   (fetchNuGet {
     pname = "System.Private.Uri";
     version = "4.3.0";
diff --git a/pkgs/by-name/nb/nbxplorer/package.nix b/pkgs/by-name/nb/nbxplorer/package.nix
index bda82fc53637..2bdb5944612d 100644
--- a/pkgs/by-name/nb/nbxplorer/package.nix
+++ b/pkgs/by-name/nb/nbxplorer/package.nix
@@ -7,13 +7,13 @@
 
 buildDotnetModule rec {
   pname = "nbxplorer";
-  version = "2.5.7";
+  version = "2.5.16";
 
   src = fetchFromGitHub {
     owner = "dgarage";
     repo = "NBXplorer";
     rev = "v${version}";
-    sha256 = "sha256-Di/m8L6QggDZHgrQXDD69MBT4xGuilIAV4y/8raxLu4=";
+    sha256 = "sha256-4hhnw7NNqJ4Q3UPqDlw5X/R0yGlte7YwWd9lpX0n8Fo=";
   };
 
   projectFile = "NBXplorer/NBXplorer.csproj";
