From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.nbd: init at 1.20.2
Date: Wed, 02 Oct 2024 13:07:38 +0000
Message-ID: <345908.c2388601912@nixpkgs.nixlore.dev>
In-Reply-To: <345908@nixpkgs.nixlore.dev>
References: <345908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345908#issuecomment-2388601912
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OCaml bindings require a “recent” version of the compiler. Wrong configurations can be detected at evaluation time, e.g. by adding the following assertion:

~~~
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -16,6 +16,9 @@
   autoreconfHook,
 }:

+lib.throwIf (buildOcamlBindings && !lib.versionAtLeast ocamlPackages.ocaml.version "4.05")
+  "OCaml binding are not available for OCaml < 4.05"
+
 stdenv.mkDerivation rec {
   pname = "libnbd";
   version = "1.20.2";
~~~
