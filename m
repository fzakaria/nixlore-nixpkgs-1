From: "John Letey" <john@noble.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains.plugins: add buf
Date: Wed, 16 Oct 2024 09:22:58 +0000
Message-ID: <348991.patch.c202e5fc4c83@nixpkgs.nixlore.dev>
In-Reply-To: <348991@nixpkgs.nixlore.dev>
References: <348991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348991/commits/c202e5fc4c837c08e18bd0f7727adce75b09156a
X-GitHub-Login: johnletey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/plugins.json    | 142 +++++++++++-------
 1 file changed, 86 insertions(+), 56 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index 6d13dfb586cd..6f2a0fce9968 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -130,7 +130,7 @@
       ],
       "builds": {
         "241.18034.1093": null,
-        "242.21829.162": "https://plugins.jetbrains.com/files/6981/596022/ini-242.21829.162.zip",
+        "242.21829.162": null,
         "242.22855.126": "https://plugins.jetbrains.com/files/6981/608006/ini-242.22855.126.zip",
         "242.22855.75": "https://plugins.jetbrains.com/files/6981/608006/ini-242.22855.126.zip",
         "242.22855.90": "https://plugins.jetbrains.com/files/6981/608006/ini-242.22855.126.zip",
@@ -160,17 +160,17 @@
         "webstorm"
       ],
       "builds": {
-        "241.18034.1093": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.21829.162": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.22855.126": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.22855.75": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.22855.90": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.23339.11": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.23339.15": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.23339.16": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.23339.18": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.23339.19": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip",
-        "242.23339.24": "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip"
+        "241.18034.1093": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.21829.162": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.22855.126": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.22855.75": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.22855.90": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.23339.11": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.23339.15": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.23339.16": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.23339.18": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.23339.19": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip",
+        "242.23339.24": "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip"
       },
       "name": "acejump"
     },
@@ -386,16 +386,16 @@
       ],
       "builds": {
         "241.18034.1093": "https://plugins.jetbrains.com/files/10037/585243/CSVEditor-3.4.0-241.zip",
-        "242.21829.162": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.22855.126": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.22855.75": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.22855.90": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.23339.11": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.23339.15": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.23339.16": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.23339.18": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.23339.19": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip",
-        "242.23339.24": "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip"
+        "242.21829.162": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.22855.126": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.22855.75": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.22855.90": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.23339.11": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.23339.15": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.23339.16": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.23339.18": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.23339.19": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip",
+        "242.23339.24": "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip"
       },
       "name": "csv-editor"
     },
@@ -416,17 +416,17 @@
         "webstorm"
       ],
       "builds": {
-        "241.18034.1093": "https://plugins.jetbrains.com/files/11349/605838/aws-toolkit-jetbrains-standalone-3.29-241.zip",
-        "242.21829.162": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.22855.126": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.22855.75": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.22855.90": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.23339.11": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.23339.15": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.23339.16": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.23339.18": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.23339.19": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip",
-        "242.23339.24": "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip"
+        "241.18034.1093": "https://plugins.jetbrains.com/files/11349/617334/aws-toolkit-jetbrains-standalone-3.32-241.zip",
+        "242.21829.162": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.22855.126": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.22855.75": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.22855.90": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.23339.11": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.23339.15": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.23339.16": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.23339.18": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.23339.19": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip",
+        "242.23339.24": "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip"
       },
       "name": "aws-toolkit"
     },
@@ -540,7 +540,7 @@
         "webstorm"
       ],
       "builds": {
-        "241.18034.1093": "https://plugins.jetbrains.com/files/14004/523287/protoeditor-241.15989.49.zip",
+        "241.18034.1093": null,
         "242.21829.162": "https://plugins.jetbrains.com/files/14004/587347/protoeditor-242.21829.3.zip",
         "242.22855.126": "https://plugins.jetbrains.com/files/14004/587347/protoeditor-242.21829.3.zip",
         "242.22855.75": "https://plugins.jetbrains.com/files/14004/587347/protoeditor-242.21829.3.zip",
@@ -602,17 +602,17 @@
         "webstorm"
       ],
       "builds": {
-        "241.18034.1093": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.21829.162": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.22855.126": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.22855.75": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.22855.90": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.23339.11": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.23339.15": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.23339.16": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.23339.18": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.23339.19": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip",
-        "242.23339.24": "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip"
+        "241.18034.1093": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.21829.162": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.22855.126": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.22855.75": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.22855.90": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.23339.11": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.23339.15": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.23339.16": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.23339.18": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.23339.19": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip",
+        "242.23339.24": "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip"
       },
       "name": "github-copilot"
     },
@@ -647,6 +647,37 @@
       },
       "name": "netbeans-6-5-keymap"
     },
+    "19147": {
+      "compatible": [
+        "clion",
+        "datagrip",
+        "goland",
+        "idea-community",
+        "idea-ultimate",
+        "mps",
+        "phpstorm",
+        "pycharm-community",
+        "pycharm-professional",
+        "rider",
+        "ruby-mine",
+        "rust-rover",
+        "webstorm"
+      ],
+      "builds": {
+        "241.18034.1093": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.21829.162": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.22855.126": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.22855.75": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.22855.90": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.23339.11": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.23339.15": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.23339.16": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.23339.18": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.23339.19": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip",
+        "242.23339.24": "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip"
+      },
+      "name": "buf-for-protocol-buffers"
+    },
     "20146": {
       "compatible": [
         "clion",
@@ -685,18 +716,18 @@
         "rust-rover"
       ],
       "builds": {
-        "242.22855.126": "https://plugins.jetbrains.com/files/22407/608018/intellij-rust-242.22855.126.zip",
-        "242.22855.75": "https://plugins.jetbrains.com/files/22407/608018/intellij-rust-242.22855.126.zip",
-        "242.23339.11": "https://plugins.jetbrains.com/files/22407/608018/intellij-rust-242.22855.126.zip"
+        "242.22855.126": "https://plugins.jetbrains.com/files/22407/611483/intellij-rust-242.22855.133.zip",
+        "242.22855.75": "https://plugins.jetbrains.com/files/22407/611483/intellij-rust-242.22855.133.zip",
+        "242.23339.11": "https://plugins.jetbrains.com/files/22407/611483/intellij-rust-242.22855.133.zip"
       },
       "name": "rust"
     }
   },
   "files": {
     "https://plugins.jetbrains.com/files/10037/585243/CSVEditor-3.4.0-241.zip": "sha256-QwguD4ENrL7GxmX+CGEyCPowbAPNpYgntVGAbHxOlyQ=",
-    "https://plugins.jetbrains.com/files/10037/585266/CSVEditor-3.4.0-242.zip": "sha256-CpIsmOIblkC5xMnKidbI+G+2QcZtXczu0rOSMtUcJPs=",
-    "https://plugins.jetbrains.com/files/11349/605838/aws-toolkit-jetbrains-standalone-3.29-241.zip": "sha256-rMgAPGqgERLKmMNafg17h//WR9Z+etkawd/OdDse4eI=",
-    "https://plugins.jetbrains.com/files/11349/605840/aws-toolkit-jetbrains-standalone-3.29-242.zip": "sha256-bIj7qOW4CBCwNiBK700Zh90Ijy2I+78rwN5zhUeMwuw=",
+    "https://plugins.jetbrains.com/files/10037/614791/intellij-csv-validator-4.0.0.zip": "sha256-DuztEfLOmwSWrWk+Q9rWYn/BzHrkx2giKTTpIbZdAOQ=",
+    "https://plugins.jetbrains.com/files/11349/617334/aws-toolkit-jetbrains-standalone-3.32-241.zip": "sha256-ovkkdCpjv6ceBwflelOS/hqbeli447pgDzwZLdwIimg=",
+    "https://plugins.jetbrains.com/files/11349/617336/aws-toolkit-jetbrains-standalone-3.32-242.zip": "sha256-HLsLENaV1sJuVdhhK1ZYc6AQjkii5WRjGvA92oYAfUk=",
     "https://plugins.jetbrains.com/files/12062/508223/keymap-vscode-241.14494.150.zip": "sha256-LeQ5vi9PCJYmWNmT/sutWjSlwZaAYYuEljVJBYG2VpY=",
     "https://plugins.jetbrains.com/files/12062/586741/keymap-vscode-242.20224.385.zip": "sha256-LpooujwYaX339yZJVe7HPYIOw+YdJLeEtRgwPxLJ9eI=",
     "https://plugins.jetbrains.com/files/12559/508216/keymap-eclipse-241.14494.150.zip": "sha256-/hEx0gIFvUXD799tRmMHAt9Z5ziFgaQs1RX0zQwTJIA=",
@@ -704,21 +735,20 @@
     "https://plugins.jetbrains.com/files/13017/508253/keymap-visualStudio-241.14494.150.zip": "sha256-tNgt0vIkdCB/LcaSj58mT6cNlw4lytRo0cZSt7sIERU=",
     "https://plugins.jetbrains.com/files/13017/591092/keymap-visualStudio-242.21829.44.zip": "sha256-aIwiMT30L3KCvbrkMUdgDdUdyBqGmT4w6c4pZEnMGNo=",
     "https://plugins.jetbrains.com/files/1347/606389/scala-intellij-bin-2024.2.28.zip": "sha256-N5Hp9w/5aTYsZCRjdGCg0g1IlmRX/Lgi7Fx9OUJGz14=",
-    "https://plugins.jetbrains.com/files/14004/523287/protoeditor-241.15989.49.zip": "sha256-cltbHY5OOvf29otDNsF9Q2shJHDdW6UMbzDdZ6OATtI=",
     "https://plugins.jetbrains.com/files/14004/587347/protoeditor-242.21829.3.zip": "sha256-Y6xplTjA9bmhwLS9clcu/4znltSgDsga8Na5BmOWX5E=",
     "https://plugins.jetbrains.com/files/14004/608477/protoeditor-242.23339.11.zip": "sha256-gI3sY4jDXsY6pUhzqejJnvGJwLj6bNMs45UR8ekrZcs=",
     "https://plugins.jetbrains.com/files/14059/82616/darcula-pitch-black.jar": "sha256-eXInfAqY3yEZRXCAuv3KGldM1pNKEioNwPB0rIGgJFw=",
     "https://plugins.jetbrains.com/files/164/590339/IdeaVIM-2.16.0.zip": "sha256-uMIrYoZE16X/K96HuDJx8QMh6wUbi4+qSw+HJAq7ukI=",
-    "https://plugins.jetbrains.com/files/17718/607289/github-copilot-intellij-1.5.24.6840.zip": "sha256-2jcTuQruuUJUKEnomzl4DmqYZelk8Gygh8NT0PRwuOw=",
+    "https://plugins.jetbrains.com/files/17718/614143/github-copilot-intellij-1.5.25.10.zip": "sha256-ojgMMWdS0hdv8xzPgs7X31dKj84Rwg20PlFevL2gsNg=",
     "https://plugins.jetbrains.com/files/18444/165585/NetBeans6.5Keymap.zip": "sha256-KrzZTKZMQqoEMw+vDUv2jjs0EX0leaPBkU8H/ecq/oI=",
+    "https://plugins.jetbrains.com/files/19147/541655/intellij-buf-0.4.1-signed.zip": "sha256-rTdBtqFaGAgfvo2834JH2thSisMSkGgfkzqigmodQig=",
     "https://plugins.jetbrains.com/files/20146/537545/Mermaid-0.0.22_IJ.232.zip": "sha256-DUiIQYIzYoXmgtBakSLtMB+xxJMaR70Jgg9erySa3wQ=",
     "https://plugins.jetbrains.com/files/2162/542984/StringManipulation-9.14.1.zip": "sha256-OqeQCqFe8iW/8NPg+9i+UKh+twIPQ9uLZrItMukCi7k=",
-    "https://plugins.jetbrains.com/files/22407/608018/intellij-rust-242.22855.126.zip": "sha256-mIiNKoSmkHxoKdHiDPN19wH8ejhRS2F0Cb63E7PDXP0=",
+    "https://plugins.jetbrains.com/files/22407/611483/intellij-rust-242.22855.133.zip": "sha256-s066u7JKJTUgBS7kQGaICaYmh7YjgsyhHVSugWUAVOM=",
     "https://plugins.jetbrains.com/files/631/608464/python-242.23339.11.zip": "sha256-qXKW4C5/XMw1MgZxUZt2RlmycNN4zRcKMsTbkKS/lTU=",
-    "https://plugins.jetbrains.com/files/6981/596022/ini-242.21829.162.zip": "sha256-J6v5zHD7n1uqp3p2TptZpkPbGtkdFZdNCA+Xw4aHKDE=",
     "https://plugins.jetbrains.com/files/6981/608006/ini-242.22855.126.zip": "sha256-TtBD4NuLhPbhod56wYtg4jY1yNSK+mTp6mEhDgtidBU=",
     "https://plugins.jetbrains.com/files/6981/609355/ini-242.23339.18.zip": "sha256-WucgAKBoKxnZvRfN2g8in8LjOOKAtECEN0sGcz28j4c=",
-    "https://plugins.jetbrains.com/files/7086/518678/AceJump.zip": "sha256-kVUEgfEKUupV/qlB4Dpzi5pFHjhVvX74XIPetKtjysM=",
+    "https://plugins.jetbrains.com/files/7086/610924/AceJump.zip": "sha256-Qp24juITBXEF5izdzayWq28Ioy4/kgT0qz6snZ0dND0=",
     "https://plugins.jetbrains.com/files/7219/605730/Symfony_Plugin-2024.1.276.zip": "sha256-drNmhJMe+kuY2fcHjY+SQmkACvFk0rVI4vAhyZ/bgLc=",
     "https://plugins.jetbrains.com/files/7320/596012/PHP_Annotations-11.0.3.zip": "sha256-kRqgAW0bYEWLTCC6q2hhPmDwnOx3kiuqPhriZWizxTw=",
     "https://plugins.jetbrains.com/files/7322/595111/python-ce-242.21829.142.zip": "sha256-DwQNhbNO1zk75lcf35spNnzo0u103UAhXignhO+grek=",
