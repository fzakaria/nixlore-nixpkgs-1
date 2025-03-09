From: "Kate" <kit-ty-kate@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opam-repository: remove broken/unnecessary patch
Date: Sun, 09 Mar 2025 17:00:44 +0000
Message-ID: <388471.patch.f78d7e3a4d6c@nixpkgs.nixlore.dev>
In-Reply-To: <388471@nixpkgs.nixlore.dev>
References: <388471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388471/commits/f78d7e3a4d6c6e9f7ab609f7463fd3d9c7a1af0f
X-GitHub-Login: kit-ty-kate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/opam-repository/default.nix |  6 ---
 .../opam-repository/download-tool.patch       | 37 -------------------
 2 files changed, 43 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/opam-repository/download-tool.patch

diff --git a/pkgs/development/ocaml-modules/opam-repository/default.nix b/pkgs/development/ocaml-modules/opam-repository/default.nix
index 61b9bc4133c1..5cde7b3ce055 100644
--- a/pkgs/development/ocaml-modules/opam-repository/default.nix
+++ b/pkgs/development/ocaml-modules/opam-repository/default.nix
@@ -10,12 +10,6 @@ buildDunePackage {
 
   inherit (opam-format) src version;
 
-  patches = [ ./download-tool.patch ];
-  postPatch = ''
-    substituteInPlace src/repository/opamRepositoryConfig.ml \
-      --replace-fail "SUBSTITUTE_NIXOS_CURL_PATH" "\"${curl}/bin/curl\""
-  '';
-
   propagatedBuildInputs = [ opam-format ];
 
   configureFlags = [ "--disable-checks" ];
diff --git a/pkgs/development/ocaml-modules/opam-repository/download-tool.patch b/pkgs/development/ocaml-modules/opam-repository/download-tool.patch
deleted file mode 100644
index 9cc5f43f34f1..000000000000
--- a/pkgs/development/ocaml-modules/opam-repository/download-tool.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/src/repository/opamRepositoryConfig.ml b/src/repository/opamRepositoryConfig.ml
-index c2954c1d..528fc621 100644
---- a/src/repository/opamRepositoryConfig.ml
-+++ b/src/repository/opamRepositoryConfig.ml
-@@ -27,31 +27,7 @@ type 'a options_fun =
-   'a
- 
- let default = {
--  download_tool = lazy (
--    let os = OpamStd.Sys.os () in
--    try
--      let curl = "curl", `Curl in
--      let tools =
--        match os with
--        | Darwin  -> ["wget", `Default; curl]
--        | FreeBSD -> ["fetch", `Default ; curl]
--        | OpenBSD -> ["ftp", `Default; curl]
--        | _ -> [curl; "wget", `Default]
--      in
--      let cmd, kind =
--        List.find (fun (c,_) -> OpamSystem.resolve_command c <> None) tools
--      in
--      [ CIdent cmd, None ], kind
--    with Not_found ->
--      OpamConsole.error_and_exit `Configuration_error
--        "Could not find a suitable download command. Please make sure you \
--         have %s installed, or specify a custom command through variable \
--         OPAMFETCH."
--        (match os with
--         | FreeBSD -> "fetch"
--         | OpenBSD -> "ftp"
--         | _ -> "either \"curl\" or \"wget\"")
--  );
-+  download_tool = lazy ([ CIdent SUBSTITUTE_NIXOS_CURL_PATH, None ], `Curl);
-   validation_hook = None;
-   retries = 3;
-   force_checksums = None;
