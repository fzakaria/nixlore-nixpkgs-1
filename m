From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.xenstore_transport: 1.3.0 -> 1.4.0
Date: Wed, 09 Apr 2025 19:33:15 +0000
Message-ID: <397450.c2790798036@nixpkgs.nixlore.dev>
In-Reply-To: <397450@nixpkgs.nixlore.dev>
References: <397450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397450#issuecomment-2790798036
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, it's just the patch that needs to be removed. It's as simple as the following patch, but I can't push to PR branches.
```diff
diff --git a/pkgs/development/ocaml-modules/xenstore-tool/default.nix b/pkgs/development/ocaml-modules/xenstore-tool/default.nix
index df61ab0eb491..d7c85b729c80 100644
--- a/pkgs/development/ocaml-modules/xenstore-tool/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore-tool/default.nix
@@ -11,10 +11,6 @@ buildDunePackage {
 
   inherit (xenstore_transport) src version;
 
-  postPatch = ''
-    substituteInPlace cli/dune --replace 'libraries ' 'libraries camlp-streams '
-  '';
-
   buildInputs = [
     camlp-streams
     xenstore_transport
```
