From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: fix evaluation when no settings is defined
Date: Fri, 08 Nov 2024 00:09:07 +0000
Message-ID: <354361.patch.d1f742488815@nixpkgs.nixlore.dev>
In-Reply-To: <354361@nixpkgs.nixlore.dev>
References: <354361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354361/commits/d1f742488815333bbad3c8728f54025d2038424b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before it would fail on line 11 where we check if postgres is used with
an error that the undefined option settings was accessed.
---
 nixos/modules/services/monitoring/grafana.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index eae2658b7ffb..dbbec443bf42 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -255,6 +255,7 @@ in
         Grafana settings. See <https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/>
         for available options. INI format is used.
       '';
+      default = { };
       type = types.submodule {
         freeformType = settingsFormatIni.type;
 
