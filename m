From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.system_stats: fix build on darwin
Date: Sat, 09 Nov 2024 11:38:45 +0000
Message-ID: <354748.patch.d1478e78c0ac@nixpkgs.nixlore.dev>
In-Reply-To: <354748@nixpkgs.nixlore.dev>
References: <354748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354748/commits/d1478e78c0aca20bc231c81e908c1c8fe65f1645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build was failing with:

darwin/io_analysis.c:71:21: error: variable length array used
[-Werror,-Wvla]
                        char device_name[kMaxDiskNameSize];
                                         ^~~~~~~~~~~~~~~~
---
 pkgs/servers/sql/postgresql/ext/system_stats.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/system_stats.nix b/pkgs/servers/sql/postgresql/ext/system_stats.nix
index c1700fc0380d..03d3034079a1 100644
--- a/pkgs/servers/sql/postgresql/ext/system_stats.nix
+++ b/pkgs/servers/sql/postgresql/ext/system_stats.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-/xXnui0S0ZjRw7P8kMAgttHVv8T41aOhM3pM8P0OTig=";
   };
 
+  buildFlags = [ "PG_CFLAGS=-Wno-error=vla" ];
+
   installPhase = ''
     runHook preInstall
 
