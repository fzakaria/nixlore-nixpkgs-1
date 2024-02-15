From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tinyproxy: add quotes around the filter path
Date: Thu, 15 Feb 2024 12:24:13 +0000
Message-ID: <289025.patch.149fb601dd15@nixpkgs.nixlore.dev>
In-Reply-To: <289025@nixpkgs.nixlore.dev>
References: <289025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289025/commits/149fb601dd1546587934c74724ff7fb700c75380
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using already existing function
---
 nixos/modules/services/networking/tinyproxy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/tinyproxy.nix b/nixos/modules/services/networking/tinyproxy.nix
index 8ff12b52f10c..2b7509e99ca4 100644
--- a/nixos/modules/services/networking/tinyproxy.nix
+++ b/nixos/modules/services/networking/tinyproxy.nix
@@ -7,6 +7,7 @@ let
   mkValueStringTinyproxy = with lib; v:
         if true  ==         v then "yes"
         else if false ==    v then "no"
+        else if types.path.check v then ''"${v}"''
         else generators.mkValueStringDefault {} v;
   mkKeyValueTinyproxy = {
     mkValueString ? mkValueStringDefault {}
