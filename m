From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-web-calendar: init at 1.41, add module
Date: Fri, 25 Oct 2024 15:21:52 +0000
Message-ID: <342518.rc1816912446@nixpkgs.nixlore.dev>
In-Reply-To: <342518.patch.f9339a82a457@nixpkgs.nixlore.dev>
References: <342518@nixpkgs.nixlore.dev> <342518.patch.f9339a82a457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342518#discussion_r1816912446
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/open-web-calendar.nix b/nixos/modules/services/web-apps/open-web-calendar.nix
> @@ -0,0 +1,166 @@
> [...]
> +      let
> +        nixosSpec = calendarSettingsFormat.generate "nixos_specification.json" cfg.calendarSettings;
> +      in
> +      ''
> +        ${pkgs.yq}/bin/yq -s '.[0] * .[1]' open_web_calendar/default_specification.yml ${nixosSpec} > newspec.json
> +        mv newspec.json open_web_calendar/default_specification.yml
> +      '';
> +  });

I think this could be solved using `override` instead.

One way to do it would be this:

```diff
diff --git a/nixos/modules/services/web-apps/open-web-calendar.nix b/nixos/modules/services/web-apps/open-web-calendar.nix
index 70db9e1fa216..863e8881a258 100644
--- a/nixos/modules/services/web-apps/open-web-calendar.nix
+++ b/nixos/modules/services/web-apps/open-web-calendar.nix
@@ -18,18 +18,15 @@ let
     ;
   cfg = config.services.open-web-calendar;
 
-  finalPackage = cfg.package.overrideAttrs (old: {
+  nixosSpec = calendarSettingsFormat.generate "nixos_specification.json" cfg.calendarSettings;
+  finalPackage = cfg.package.override {
     # The calendarSettings need to be merged with the default_specification.yml
     # in the source. This way we use upstreams default values but keep everything overridable.
-    prePatch =
-      let
-        nixosSpec = calendarSettingsFormat.generate "nixos_specification.json" cfg.calendarSettings;
-      in
-      ''
-        ${pkgs.yq}/bin/yq -s '.[0] * .[1]' open_web_calendar/default_specification.yml ${nixosSpec} > newspec.json
-        mv newspec.json open_web_calendar/default_specification.yml
-      '';
-  });
+    defaultSpecificationFile = pkgs.runCommand "custom-default_specification.yml" {} ''
+      ${pkgs.yq}/bin/yq -s '.[0] * .[1]' ${cfg.package}/${cfg.package.defaultSpecificationPath} ${nixosSpec} > $out
+    '';
+  };
+
   inherit (finalPackage) python;
   pythonEnv = python.buildEnv.override { extraLibs = [ (python.pkgs.toPythonModule finalPackage) ]; };
 
diff --git a/pkgs/by-name/op/open-web-calendar/package.nix b/pkgs/by-name/op/open-web-calendar/package.nix
index a973d0c6aa73..1d1f0ace7145 100644
--- a/pkgs/by-name/op/open-web-calendar/package.nix
+++ b/pkgs/by-name/op/open-web-calendar/package.nix
@@ -3,6 +3,8 @@
   python3,
   fetchPypi,
   nixosTests,
+
+  defaultSpecificationFile ? null,
 }:
 
 let
@@ -26,6 +28,10 @@ python.pkgs.buildPythonApplication rec {
     ln -s $PWD/features open_web_calendar/features
   '';
 
+  postInstall = lib.optionalString (defaultSpecificationFile != null) ''
+    install -D ${defaultSpecificationFile} $out/$defaultSpecificationPath
+  '';
+
   build-system = with python.pkgs; [
     hatchling
     hatch-vcs
@@ -55,6 +61,8 @@ python.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "open_web_calendar.app" ];
 
+  defaultSpecificationPath = "${python.sitePackages}/open_web_calendar/default_specification.yml";
+
   passthru = {
     inherit python;
     tests = {

```
