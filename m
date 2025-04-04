From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: fix updater with filling pname and version
Date: Fri, 04 Apr 2025 17:13:30 +0000
Message-ID: <395998.r2743669965@nixpkgs.nixlore.dev>
In-Reply-To: <395998@nixpkgs.nixlore.dev>
References: <395998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395998#pullrequestreview-2743669965
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am not able to succesfully run nixpkgs-update

logs
```
$ nix run --option extra-substituters 'https://nix-community.cachix.org/' --option extra-trusted-public-keys 'nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=' github:ryantm/nixpkgs-update -- update 'dprint-plugins.dprint-plugin-jupyter 0.1.5 0.2.0'
[options] github_user: phanirithvij, pull_request: NO, batch_update: NO, calculate_outpaths: NO, cve_report: NO, nixpkgs-review: NO, nixpkgs_dir: "/shed/Projects/nixhome/nixpkgs/full", use attrpath: NO
For attrpath dprint-plugins.dprint-plugin-jupyter, using log file: /run/user/1000/nixpkgs-update/dprint-plugins.dprint-plugin-jupyter/2025-04-04.log
dprint-plugins.dprint-plugin-jupyter 0.1.5 -> 0.2.0
attrpath: dprint-plugins.dprint-plugin-jupyter
[version]
[version] skipping because derivation has updateScript
[rustCrateVersion]
[rustCrateVersion] No cargoSha256 or cargoHash found
[golangModuleVersion]
[golangModuleVersion] Not a buildGoModule package with vendorSha256 or vendorHash
[npmDepsVersion]
[npmDepsVersion] No npmDepsHash
[updateScript]
[updateScript] Success
[updateScript]
Going to be running update for following packages:
 - dprint-plugin-jupyter-0.1.5

Press Enter key to continue...
Running update for:
Enqueuing group of 1 packages
 - dprint-plugin-jupyter-0.1.5: UPDATING ...
 - dprint-plugin-jupyter-0.1.5: DONE.

Packages updated!

Diff after rewrites:
diff --git a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
index f1ac0eae9708..6d3533bf2f61 100644
--- a/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
+++ b/pkgs/by-name/dp/dprint/plugins/dprint-plugin-jupyter.nix
@@ -1,7 +1,7 @@
 { mkDprintPlugin }:
 mkDprintPlugin {
   description = "Jupyter notebook code block formatter.";
-  hash = "sha256-877CEZbMlj9cHkFtl16XCnan37SeEGUL3BHaUKUv8S4=";
+  hash = "sha256-IlGwt2TnKeH9NwmUmU1keaTInXgYQVLIPNnr30A9lsM=";
   initConfig = {
     configExcludes = [ ];
     configKey = "jupyter";
@@ -9,6 +9,6 @@ mkDprintPlugin {
   };
   pname = "dprint-plugin-jupyter";
   updateUrl = "https://plugins.dprint.dev/dprint/jupyter/latest.json";
-  url = "https://plugins.dprint.dev/jupyter-0.1.5.wasm";
-  version = "0.1.5";
+  url = "https://plugins.dprint.dev/jupyter-0.2.0.wasm";
+  version = "0.2.0";
 }

Old version 0.1.5" not present in master derivation file with contents: { mkDprintPlugin }:
mkDprintPlugin {
  description = "Jupyter notebook code block formatter.";
  hash = "sha256-IlGwt2TnKeH9NwmUmU1keaTInXgYQVLIPNnr30A9lsM=";
  initConfig = {
    configExcludes = [ ];
    configKey = "jupyter";
    fileExtensions = [ "ipynb" ];
  };
  pname = "dprint-plugin-jupyter";
  updateUrl = "https://plugins.dprint.dev/dprint/jupyter/latest.json";
  url = "https://plugins.dprint.dev/jupyter-0.2.0.wasm";
  version = "0.2.0";
}

[result] Failed to update dprint-plugins.dprint-plugin-jupyter 0.1.5 -> 0.2.0
```
But LGTM. thanks for catching it.

Reviewed-by: phanirithvij <phanirithvij@users.noreply.github.com>
