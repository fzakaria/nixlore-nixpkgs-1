From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Tue, 29 Oct 2024 14:12:32 +0000
Message-ID: <332341.c2444391105@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2444391105
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review pr 332341` returns an error for me (something about `/nix/store/0g4slq4f5l4ps4k7gkcvx0zs3vkvpdri-antora-ui-default-0: cannot execute binary file`). Could you investigate please?

*v7* works around the issue by installing the UI bundle in the `$out` directory:

```patch
diff --git a/pkgs/by-name/an/antora-ui-default/package.nix b/pkgs/by-name/an/antora-ui-default/package.nix
index b0ae50e094dc..2e1278026ae8 100644
--- a/pkgs/by-name/an/antora-ui-default/package.nix
+++ b/pkgs/by-name/an/antora-ui-default/package.nix
@@ -41,7 +41,14 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitLab srcFetchFromGitLab;

   phases = [ "installPhase" ];
-  installPhase = ''install --mode 755 -D "$src/ui-bundle.zip" "$out"'';
+
+  # Install '$src/ui-bundle.zip' to '$out/ui-bundle.zip' instead of '$out' to
+  # prevent the ZIP from being misidentified as a binary [1].
+  #
+  # [1]: https://github.com/NixOS/nixpkgs/blob/8885a1e21ad43f8031c738a08029cd1d4dcbc2f7/pkgs/stdenv/generic/setup.sh#L792-L795
+  installPhase = ''
+    install --mode 755 -D "$src/ui-bundle.zip" "$out/ui-bundle.zip"
+  '';

   meta = {
     description = "Antora default UI bundle";
@@ -56,8 +63,9 @@ stdenvNoCC.mkDerivation {
       > -- Antora
       >    https://docs.antora.org/antora/3.1/playbook/ui-bundle-url

-      This UI bundle is intended to be passed to `antora`'s `--ui-bundle-url`
-      flag or injected into the [`ui.bundle.url`
+      This UI bundle is available under `$out/ui-bundle.zip` and intended to be
+      passed to `antora`'s `--ui-bundle-url` flag or injected into the
+      [`ui.bundle.url`
       key](https://docs.antora.org/antora/3.1/playbook/ui-bundle-url/#url-key)
       to avoid irreproducible
       [`https://gitlab.com/antora/antora-ui-default/-/jobs/artifacts/HEAD/raw/build/ui-bundle.zip?job=bundle-stable`](https://gitlab.com/${srcFetchFromGitLab.owner}/${srcFetchFromGitLab.repo}/-/blob/${srcFetchFromGitLab.rev}/README.adoc#user-content-use-the-default-ui)
diff --git a/pkgs/by-name/an/antora/test/default.nix b/pkgs/by-name/an/antora/test/default.nix
index 08cba1660aa8..ce5e0d5f50bb 100644
--- a/pkgs/by-name/an/antora/test/default.nix
+++ b/pkgs/by-name/an/antora/test/default.nix
@@ -47,7 +47,7 @@ stdenvNoCC.mkDerivation {
           cache-dir = "$(mktemp --directory)";
           extension = if antora-lunr-extension-test then antora-lunr-extension else false;
           to-dir = placeholder "out";
-          ui-bundle-url = antora-ui-default;
+          ui-bundle-url = "${antora-ui-default}/ui-bundle.zip";
         }
       } "${playbook}"
     '';
```

It seem more reasonable to comply with the `/pkgs/stdenv/generic/setup.sh` requirements than to modify the script, even if this workaround makes the package slightly more cumbersome.
