From: "squalus" <squalus@squalus.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librewolf-bin: 129.0.2-1 -> 130.0-3
Date: Thu, 19 Sep 2024 18:45:28 +0000
Message-ID: <343093.patch.841e8638dd58@nixpkgs.nixlore.dev>
In-Reply-To: <343093@nixpkgs.nixlore.dev>
References: <343093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343093/commits/841e8638dd58dd849698bfd76fb4d69b4f0bd8df
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add update script
- add maintainer
- add support for aarch64-linux
---
 pkgs/by-name/li/librewolf-bin/info.json   | 11 ++++
 pkgs/by-name/li/librewolf-bin/package.nix | 25 ++++++---
 pkgs/by-name/li/librewolf-bin/update.py   | 68 +++++++++++++++++++++++
 3 files changed, 95 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/li/librewolf-bin/info.json
 create mode 100644 pkgs/by-name/li/librewolf-bin/update.py

diff --git a/pkgs/by-name/li/librewolf-bin/info.json b/pkgs/by-name/li/librewolf-bin/info.json
new file mode 100644
index 000000000000..281e231f9bde
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-bin/info.json
@@ -0,0 +1,11 @@
+{
+    "aarch64-linux": {
+        "hash": "sha256-yu4ZMgVf8F06FjQjLwgyhaWYKxj2cKVgq3hlswgt8C8=",
+        "url": "https://gitlab.com/api/v4/projects/24386000/packages/generic/librewolf/130.0-3/LibreWolf.aarch64.AppImage"
+    },
+    "version": "130.0-3",
+    "x86_64-linux": {
+        "hash": "sha256-hY+HiwhpKlRc+Cjn/j6ZOqlitY7bUSqTNGgWoVIQkM4=",
+        "url": "https://gitlab.com/api/v4/projects/24386000/packages/generic/librewolf/130.0-3/LibreWolf.x86_64.AppImage"
+    }
+}
diff --git a/pkgs/by-name/li/librewolf-bin/package.nix b/pkgs/by-name/li/librewolf-bin/package.nix
index 80c0875fa69c..5bf10d15c88c 100644
--- a/pkgs/by-name/li/librewolf-bin/package.nix
+++ b/pkgs/by-name/li/librewolf-bin/package.nix
@@ -1,21 +1,21 @@
 {
+  stdenvNoCC,
   lib,
   appimageTools,
   fetchurl,
+  writers,
 }:
 
 let
   pname = "librewolf-bin";
-  upstreamVersion = "129.0.2-1";
-  version = lib.replaceStrings [ "-" ] [ "." ] upstreamVersion;
-  src = fetchurl {
-    url = "https://gitlab.com/api/v4/projects/24386000/packages/generic/librewolf/${upstreamVersion}/LibreWolf.x86_64.AppImage";
-    hash = "sha256-h4SZnI2BwCSsLADYIxTXu82Jyst1hqYGHt54MnluLss=";
-  };
+  info = builtins.fromJSON (builtins.readFile ./info.json);
+  system = stdenvNoCC.hostPlatform.system;
+  src = fetchurl (info.${system});
+  version = info.version;
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
 appimageTools.wrapType2 {
-  inherit pname version src;
+  inherit pname src version;
 
   extraInstallCommands = ''
     mv $out/bin/{${pname},librewolf}
@@ -23,12 +23,19 @@ appimageTools.wrapType2 {
     install -Dm444 ${appimageContents}/librewolf.png -t $out/share/pixmaps
   '';
 
+  passthru.updateScript = writers.writePython3 "librewolf-bin-update" { flakeIgnore = [ "E501" ]; } (
+    builtins.readFile ./update.py
+  );
+
   meta = {
     description = "Fork of Firefox, focused on privacy, security and freedom (upstream AppImage release)";
     homepage = "https://librewolf.net";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ ];
-    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ squalus ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
     mainProgram = "librewolf";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/li/librewolf-bin/update.py b/pkgs/by-name/li/librewolf-bin/update.py
new file mode 100644
index 000000000000..2a38da016e3c
--- /dev/null
+++ b/pkgs/by-name/li/librewolf-bin/update.py
@@ -0,0 +1,68 @@
+import base64
+import json
+import urllib.request
+
+INFO_PATH = 'pkgs/by-name/li/librewolf-bin/info.json'
+
+
+def download_str(url):
+    return urllib.request.urlopen(url).read().decode('utf-8')
+
+
+def read_info():
+    with open(INFO_PATH, 'r') as f:
+        return json.load(f)
+
+
+def write_info(info):
+    with open(INFO_PATH, 'w') as f:
+        json.dump(info, f, indent=4, sort_keys=True)
+        f.write('\n')
+
+
+def sha256_hex_to_sri(hex):
+    return 'sha256-' + base64.b64encode(bytes.fromhex(hex)).decode()
+
+
+def find_link(links, suffix):
+    for link in links:
+        if link['name'].endswith(suffix):
+            return link
+    return None
+
+
+def parse_sha256_file(data):
+    sp = data.strip().split()
+    if len(sp) != 2:
+        raise (Exception('Failed to parse sha256 file'))
+    return sha256_hex_to_sri(sp[0])
+
+
+prev_info = read_info()
+next_info = prev_info
+
+latest_url = "https://gitlab.com/api/v4/projects/librewolf-community%2Fbrowser%2Fappimage/releases/permalink/latest"
+latest = json.loads(download_str(latest_url))
+print(latest)
+tag_name = latest['tag_name']
+next_info['version'] = tag_name.removeprefix('v')
+print(f'tag_name: {tag_name}')
+links = latest['assets']['links']
+
+platforms = {'x86_64': 'x86_64-linux', 'aarch64': 'aarch64-linux'}
+for (upstream_platform, nixos_platform) in platforms.items():
+    sha256_link = find_link(links, f'{upstream_platform}.AppImage.sha256')
+    if sha256_link is None:
+        raise (Exception(f'No sha256 link found for platform: {upstream_platform}'))
+    appimage_link = find_link(links, f'{upstream_platform}.AppImage')
+    if appimage_link is None:
+        raise (Exception(f'No appimage link found for platform: {upstream_platform}'))
+    sha256_file = download_str(sha256_link['url'])
+    sha256_sri = parse_sha256_file(sha256_file)
+    appimage_url = appimage_link['url']
+    print(f'nixos_platform: {nixos_platform}')
+    print(f'  sha256: {sha256_sri}')
+    print(f'  url: {appimage_url}')
+    next_info[nixos_platform] = {'url': appimage_url, 'hash': sha256_sri}
+
+write_info(next_info)
