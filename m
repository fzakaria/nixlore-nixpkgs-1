From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 16 Oct 2025 18:08:25 +0000
Message-ID: <406725.c3412178010@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3412178010
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@different-error , looks like v4.2.0 has released. I tried it locally, and the CLI seems to be working well just the same:
```diff
diff --git a/pkgs/nordvpn/package.nix b/pkgs/nordvpn/package.nix
index 0038a2d..b9c68c7 100644
--- a/pkgs/nordvpn/package.nix
+++ b/pkgs/nordvpn/package.nix
@@ -42,13 +42,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nordvpn";
-  version = "4.0.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "NordSecurity";
     repo = "nordvpn-linux";
     tag = finalAttrs.version;
-    hash = "sha256-0GgMIFi6qrO7NG94vvWprwWr+8j87M5eH5W/pCtSWqs=";
+    hash = "sha256-9uh/UkOS84tVeW/d6qQ6bYPXzGXEoD21QHzrcMcdj7M=";
   };
 
   nativeBuildInputs = [
@@ -64,7 +64,7 @@ buildGoModule (finalAttrs: {
     libxml2_13
   ];
 
-  vendorHash = "sha256-GREoxjXqb28nabNvvcGjQA1rG4h9e/gINqEPY4++6Oo=";
+  vendorHash = "sha256-eUM69CQjbML8fWRG8H3w6x4M+E51YrXX/UCUFHerQmM=";
 
   modPostBuild = ''
     patch -p0 < ${./gokogiri-xpath-expression.patch}
```
Perhaps we could also start a separate PR to begin packaging the new GUI that NordVPN open sourced with v4.2.0:

- GUI Build
  - https://github.com/NordSecurity/nordvpn-linux/blob/4.2.0/gui/BUILD.md
  - https://github.com/NordSecurity/nordvpn-linux/blob/4.2.0/.github/workflows/gui_ci.yml
- v4.0.0 vs v4.2.0
  - https://github.com/NordSecurity/nordvpn-linux/compare/919fc28253c3ad802403ea156ea511ab2d131e40..84d6668db19105aa50be23f24cadd62da6eff995
