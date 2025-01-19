From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php84Extensions.datadog_trace: mark broken
Date: Sun, 19 Jan 2025 16:56:58 +0000
Message-ID: <375109.patch.22ee62f58d74@nixpkgs.nixlore.dev>
In-Reply-To: <375109@nixpkgs.nixlore.dev>
References: <375109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375109/commits/22ee62f58d745154964bd47bb0cf395584a78c54
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/datadog_trace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/datadog_trace/default.nix b/pkgs/development/php-packages/datadog_trace/default.nix
index ac679a748f18..866de8be10ab 100644
--- a/pkgs/development/php-packages/datadog_trace/default.nix
+++ b/pkgs/development/php-packages/datadog_trace/default.nix
@@ -10,6 +10,7 @@
   pcre2,
   libiconv,
   darwin,
+  php,
 }:
 
 buildPecl rec {
@@ -65,5 +66,6 @@ buildPecl rec {
       bsd3
     ];
     maintainers = lib.teams.php.members;
+    broken = lib.versionAtLeast php.version "8.4";
   };
 }
