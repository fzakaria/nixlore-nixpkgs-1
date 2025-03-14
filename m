From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uwsgi: remove python2
Date: Fri, 14 Mar 2025 22:45:13 +0000
Message-ID: <389865.c2725934177@nixpkgs.nixlore.dev>
In-Reply-To: <389865@nixpkgs.nixlore.dev>
References: <389865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389865#issuecomment-2725934177
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/nixos/modules/services/web-servers/uwsgi.nix b/nixos/modules/services/web-servers/uwsgi.nix
index e4657fff7a65..296577820bf0 100644
--- a/nixos/modules/services/web-servers/uwsgi.nix
+++ b/nixos/modules/services/web-servers/uwsgi.nix
@@ -33,19 +33,9 @@ let
           c.plugins or cfg.plugins;
       plugins = unique plugins';
 
-      hasPython = v: filter (n: n == "python${v}") plugins != [ ];
-      hasPython2 = hasPython "2";
-      hasPython3 = hasPython "3";
+      hasPython3 = filter (n: n == "python3") plugins != [ ];
 
-      python =
-        if hasPython2 && hasPython3 then
-          throw "`plugins` attribute in uWSGI configuration shouldn't contain both python2 and python3"
-        else if hasPython2 then
-          cfg.package.python2
-        else if hasPython3 then
-          cfg.package.python3
-        else
-          null;
+      python = if hasPython3 then cfg.package.python3 else null;
 
       pythonEnv = python.withPackages (c.pythonPackages or (self: [ ]));

```
