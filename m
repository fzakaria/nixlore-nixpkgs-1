From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Thu, 16 Oct 2025 15:08:43 +0000
Message-ID: <373790.c3411380102@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-3411380102
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i suggest removing the bubblejail under `pkgs/by-name` and applying this patch:

[REDACTED]

both executables work this.

edit: the github UI seems to not make it obvious what the changes actually are, so here we have the patchfile:

```
diff --git a/pkgs/development/python-modules/bubblejail/default.nix b/pkgs/development/python-modules/bubblejail/default.nix
index 223314496e2b..1ec3502b5394 100644
--- a/pkgs/development/python-modules/bubblejail/default.nix
+++ b/pkgs/development/python-modules/bubblejail/default.nix
@@ -8,6 +8,7 @@
   libnotify,
   desktop-file-utils,
   scdoc,
+  qt6,
 }:
 python3.pkgs.buildPythonPackage rec {
   pname = "bubblejail";
@@ -42,17 +43,24 @@ python3.pkgs.buildPythonPackage rec {
     libseccomp
     libnotify
     desktop-file-utils
+    qt6.qtbase
   ];
 
   nativeBuildInputs = [
     # scdoc
     python3.pkgs.jinja2
+
+    qt6.wrapQtAppsHook
   ];
 
   pythonImportsCheck = [
     "bubblejail"
   ];
 
+  postInstall = ''
+    chmod +x $out/bin/{bubblejail,bubblejail-config}
+  '';
+
   meta = {
     description = "Bubblewrap based sandboxing for desktop applications";
     homepage = "https://github.com/igo95862/bubblejail/";
```

this not only achieves what @jim3692 did but also makes the GUI work.
