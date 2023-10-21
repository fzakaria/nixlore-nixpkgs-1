From: "hexclover" <47456195+hexclover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSEnvBubblewrap: Set pname, version and name correctly
Date: Sat, 21 Oct 2023 10:05:59 +0000
Message-ID: <262506.patch.5ab4b6890d56@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506/commits/5ab4b6890d56bf33d4f6a1424f0a7e89e9f72dc9
X-GitHub-Login: hexclover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In build-fhsenv-bubblewrap/default.nix:
- Add an assertion that at least one of `name` and `pname` should be
  specified. Together with the already existing assertion, this guarantees
  exactly one of `name` and `pname` is specified, and `version` may be present
  only if `pname` is specified.
- Set `pname` and `version`:
  - If `pname` is specified:
    - Set `pname` directly from the argument.
    - Set `version` from `args.version` if it is present.
  - Otherwise, `name` must be specified:
    - Set `pname` to the name part of `name`, using `lib.getName`.
    - Set `version` to the version part of `version` using `lib.getVersion`,
      but use `null` instead if `lib.getVersion` returns an empty string.
- Set `versionStr` to `-${version}` if `version` is not null, otherwise it
  is `""`. Always set `name` to `pname + versionStr`.
- In `ln -s ${bin} $out/bin/${pname}`, change `pname` to `name` to avoid
  breaking existing build procedures.
---
 .../build-fhsenv-bubblewrap/default.nix           | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index 3500e5e9216f..9ebe527ab8a4 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -27,11 +27,22 @@
 , ...
 } @ args:
 
+assert (pname != null || name != null);
 assert (pname != null || version != null) -> (name == null && pname != null); # You must declare either a name or pname + version (preferred).
 
 with builtins;
 let
-  pname = if args ? name && args.name != null then args.name else args.pname;
+  pnameAndVersion =
+  if args ? pname && args.pname != null then {
+    inherit (args) pname;
+    version = args.version or null;
+  } else {
+    pname = lib.getName args.name;
+    version = let versionFromName = lib.getVersion args.name;
+              in if versionFromName == "" then null else versionFromName;
+  };
+  pname = pnameAndVersion.pname;
+  version = pnameAndVersion.version;
   versionStr = lib.optionalString (version != null) ("-" + version);
   name = pname + versionStr;
 
@@ -239,7 +250,7 @@ in runCommandLocal name {
   };
 } ''
   mkdir -p $out/bin
-  ln -s ${bin} $out/bin/${pname}
+  ln -s ${bin} $out/bin/${name}
 
   ${extraInstallCommands}
 ''
