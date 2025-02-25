From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop.keytar: build against electron's node headers
Date: Tue, 25 Feb 2025 14:09:52 +0000
Message-ID: <384979.c2682100073@nixpkgs.nixlore.dev>
In-Reply-To: <384979@nixpkgs.nixlore.dev>
References: <384979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384979#issuecomment-2682100073
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a much less hacky solution:
```patch
diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
index 4b9411b8f75f..e163f848a7da 100644
--- a/pkgs/by-name/el/element-desktop/keytar/default.nix
+++ b/pkgs/by-name/el/element-desktop/keytar/default.nix
@@ -10,11 +10,17 @@
   xcbuild,
   fetchNpmDeps,
   npmHooks,
+  electron,
+  runCommand,
 }:

 let
   pinData = lib.importJSON ./pin.json;

+  electron-headers = runCommand "electron-headers" { } ''
+    mkdir -p $out
+    tar -C $out --strip-components=1 -xvf ${electron.headers}
+  '';
 in
 stdenv.mkDerivation rec {
   pname = "keytar";
@@ -48,8 +54,10 @@ stdenv.mkDerivation rec {
     export -f pkg-config
   '';

-  # https://nodejs.org/api/os.html#osarch
   npmFlags = [
+    # Make sure the native modules are built against electron's ABI
+    "--nodedir=${electron-headers}"
+    # https://nodejs.org/api/os.html#osarch
     "--arch=${
       if stdenv.hostPlatform.parsed.cpu.name == "i686" then
         "ia32"
```

This works because `--foo` has priority over `npm_config_foo`.
So even though `npm_config_nodedir` is still set to be `nodejs`, it uses `--nodedir` instead.
