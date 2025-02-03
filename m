From: "ayles" <selya.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perforator: init at 0.0.1
Date: Mon, 03 Feb 2025 05:31:30 +0000
Message-ID: <379022.patch.e778364274d9@nixpkgs.nixlore.dev>
In-Reply-To: <379022@nixpkgs.nixlore.dev>
References: <379022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379022/commits/e778364274d9143bea8ae21828f2bff92b894409
X-GitHub-Login: ayles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perforator is a cluster-wide continuous profiling tool designed for large data centers.
---
 pkgs/by-name/pe/perforator/manifest.json | 100 ++++++++++++++++++
 pkgs/by-name/pe/perforator/package.nix   | 115 ++++++++++++++++++++
 pkgs/by-name/pe/perforator/update.py     | 128 +++++++++++++++++++++++
 3 files changed, 343 insertions(+)
 create mode 100644 pkgs/by-name/pe/perforator/manifest.json
 create mode 100644 pkgs/by-name/pe/perforator/package.nix
 create mode 100755 pkgs/by-name/pe/perforator/update.py

diff --git a/pkgs/by-name/pe/perforator/manifest.json b/pkgs/by-name/pe/perforator/manifest.json
new file mode 100644
index 000000000000..e65ce04689b3
--- /dev/null
+++ b/pkgs/by-name/pe/perforator/manifest.json
@@ -0,0 +1,100 @@
+{
+  "version": "0.0.1",
+  "hash": "sha256-VyMpuqMvxEB654fd9rY3pT4PHXUj/GhxTv8mRiV2YC4=",
+  "tools": {
+    "aarch64-linux": {
+      "OS_SDK_ROOT-sbr:243881345": {
+        "sbr": "243881345",
+        "url": "https://devtools-registry.s3.yandex.net/243881345",
+        "hash": "sha256-FXnRYfDA2N4SVXZQ4B788lxrAjdhqpMh7MmR2Cfq32o="
+      },
+      "YMAKE_PYTHON3-4256832079": {
+        "sbr": "7335939646",
+        "url": "https://devtools-registry.s3.yandex.net/7335939646",
+        "hash": "sha256-XSatOYcaU+7hcUpj8BnoCyqhOvtGnInMm6yDxS+RDxA="
+      },
+      "LLD_ROOT-3808007503": {
+        "sbr": "7793786096",
+        "url": "https://devtools-registry.s3.yandex.net/7793786096",
+        "hash": "sha256-ihHSnw3MnQkrU4tzR/DNRSqGy7yq8tKHoYt5qQtGiI4="
+      },
+      "GO_TOOLS-3499238102": {
+        "sbr": "6608865495",
+        "url": "https://devtools-registry.s3.yandex.net/6608865495",
+        "hash": "sha256-uZuyLUpYzqyLGv89oGyrfB9nRjvI26+qo8q1V40dogY="
+      },
+      "CLANG-2518231432": {
+        "sbr": "7599285566",
+        "url": "https://devtools-registry.s3.yandex.net/7599285566",
+        "hash": "sha256-ylTWCJZozPoJ1/oa3VMqP2Ww/RQ8K6Bd2iH4z3l01Go="
+      },
+      "CLANG-1922233694": {
+        "sbr": "4748280193",
+        "url": "https://devtools-registry.s3.yandex.net/4748280193",
+        "hash": "sha256-qC4YskNrSZuyePsVW2KQMWA5P9F78DGXBVg32Tyt0EI="
+      },
+      "PYTHON": {
+        "sbr": "2989598506",
+        "url": "https://devtools-registry.s3.yandex.net/2989598506",
+        "hash": "sha256-XJrYemKGgGDKP1qLYk1K8n24pkBpg8/OJpr22BSpBTE="
+      },
+      "YMAKE": {
+        "sbr": "7851724808",
+        "url": "https://devtools-registry.s3.yandex.net/7851724808",
+        "hash": "sha256-Y4kBIz4EEd9uZioqSrEmLqguVYtnofK0jXgG0qzRpnQ="
+      },
+      "YA": {
+        "sbr": "7903410912",
+        "url": "https://devtools-registry.s3.yandex.net/7903410912",
+        "hash": "sha256-UHilHgeySJ10V8Dr5WPbw7TiVN00RO6q+bm/9GNC6HE="
+      }
+    },
+    "x86_64-linux": {
+      "OS_SDK_ROOT-sbr:243881345": {
+        "sbr": "243881345",
+        "url": "https://devtools-registry.s3.yandex.net/243881345",
+        "hash": "sha256-FXnRYfDA2N4SVXZQ4B788lxrAjdhqpMh7MmR2Cfq32o="
+      },
+      "YMAKE_PYTHON3-4256832079": {
+        "sbr": "7336031045",
+        "url": "https://devtools-registry.s3.yandex.net/7336031045",
+        "hash": "sha256-4+jvfPbrRN1G6bLc0PUPK7llfnoV3JGysAxpGCGGZ7E="
+      },
+      "LLD_ROOT-3808007503": {
+        "sbr": "7793618601",
+        "url": "https://devtools-registry.s3.yandex.net/7793618601",
+        "hash": "sha256-qHNIW+sB49o5dOovQwBYEK4C0elSDc+/KyBrPzppXhc="
+      },
+      "GO_TOOLS-3499238102": {
+        "sbr": "6608864313",
+        "url": "https://devtools-registry.s3.yandex.net/6608864313",
+        "hash": "sha256-B5clMRfSyMcG6Mfwy6gVAXKHTCAW+R3bSF2mycLUBvU="
+      },
+      "CLANG-2518231432": {
+        "sbr": "7599469156",
+        "url": "https://devtools-registry.s3.yandex.net/7599469156",
+        "hash": "sha256-vp+/HQZvP0Th1eTrq4Tnl96QQ+htuKlkB388ir/h2PQ="
+      },
+      "CLANG-1922233694": {
+        "sbr": "4748318935",
+        "url": "https://devtools-registry.s3.yandex.net/4748318935",
+        "hash": "sha256-DTiDlfcuZP26rA1NiFfVPwcM1o3aGUt0FGaLVS8r+kk="
+      },
+      "PYTHON": {
+        "sbr": "2989598506",
+        "url": "https://devtools-registry.s3.yandex.net/2989598506",
+        "hash": "sha256-XJrYemKGgGDKP1qLYk1K8n24pkBpg8/OJpr22BSpBTE="
+      },
+      "YMAKE": {
+        "sbr": "7851726171",
+        "url": "https://devtools-registry.s3.yandex.net/7851726171",
+        "hash": "sha256-FaD1+xre8EhyZQ8sM+p6TUlISEMbgklSKtgJQKy5KJg="
+      },
+      "YA": {
+        "sbr": "7903411798",
+        "url": "https://devtools-registry.s3.yandex.net/7903411798",
+        "hash": "sha256-QIShRit37Kk7HPWvE4UFClCtgYu98K8AC1Q4YYjy7Fk="
+      }
+    }
+  }
+}
diff --git a/pkgs/by-name/pe/perforator/package.nix b/pkgs/by-name/pe/perforator/package.nix
new file mode 100644
index 000000000000..35056a7482e6
--- /dev/null
+++ b/pkgs/by-name/pe/perforator/package.nix
@@ -0,0 +1,115 @@
+{
+  autoPatchelfHook,
+  fetchFromGitHub,
+  fetchurl,
+  lib,
+  runCommand,
+  stdenvNoCC,
+  writeShellScript,
+  pkgsBuildHost,
+}:
+let
+  fetch =
+    {
+      url,
+      hash,
+      name,
+    }:
+    let
+      src = fetchurl { inherit url hash; };
+    in
+    runCommand name { } ''
+      mkdir -p $out
+      tar -xf ${src} -C $out
+    '';
+
+  platforms = {
+    "x86_64-linux" = "default-linux-x86_64";
+    "aarch64-linux" = "default-linux-aarch64";
+  };
+
+  manifest = (lib.importJSON ./manifest.json);
+
+  tools = lib.mapAttrs (name: v: {
+    sbr = v.sbr;
+    pkg = fetch {
+      inherit (v) url hash;
+      inherit name;
+    };
+  }) manifest.tools.${stdenvNoCC.buildPlatform.system};
+
+  targets = [ "perforator/cmd/cli" ];
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "perforator";
+  version = manifest.version;
+
+  src = fetchFromGitHub {
+    owner = "yandex";
+    repo = "perforator";
+    rev = "v${version}";
+    hash = manifest.hash;
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  configurePhase =
+    ''
+      export YA_CACHE_DIR=.ya
+      mkdir -p $YA_CACHE_DIR/tools/v3
+    ''
+    + lib.concatStrings (
+      lib.mapAttrsToList (name: tool: ''
+        mkdir -p $YA_CACHE_DIR/tools/v3/${tool.sbr}
+        cp -sr ${tool.pkg}/* $YA_CACHE_DIR/tools/v3/${tool.sbr}
+        echo -n "2" > $YA_CACHE_DIR/tools/v3/${tool.sbr}/INSTALLED
+      '') tools
+    );
+
+  buildPhase = ''
+    ${
+      pkgsBuildHost.buildFHSEnv {
+        name = "fhs";
+        targetPkgs = pkgs: with pkgs; [ libxcrypt-legacy ];
+      }
+    }/bin/fhs ${writeShellScript "build" ''
+      ${tools.YA.pkg}/ya-bin make -T --noya-tc --target-platform ${
+        platforms.${stdenvNoCC.hostPlatform.system}
+      } -j $NIX_BUILD_CORES -o ./result ${lib.concatStringsSep " " targets}
+    ''}
+  '';
+
+  installPhase =
+    ''
+      mkdir -p $out/bin
+    ''
+    + lib.concatStrings (
+      map (target: ''
+        cp ./result/${target}/* $out/bin/
+      '') targets
+    );
+
+  passthru.updateScript =
+    [
+      ./update.py
+      "--repository"
+      "https://github.com/yandex/perforator"
+      "--output"
+      "pkgs/by-name/pe/perforator/manifest.json"
+      "--targets"
+    ]
+    ++ targets
+    ++ [ "--platforms" ]
+    ++ lib.mapAttrsToList (k: v: k) platforms;
+
+  meta = {
+    homepage = "https://github.com/yandex/perforator";
+    description = "Cluster-wide continuous profiling tool designed for large data centers";
+    license = with lib.licenses; [
+      mit
+      gpl2
+    ];
+    mainProgram = "perforator";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/pe/perforator/update.py b/pkgs/by-name/pe/perforator/update.py
new file mode 100755
index 000000000000..36099fd0da1e
--- /dev/null
+++ b/pkgs/by-name/pe/perforator/update.py
@@ -0,0 +1,128 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 common-updater-scripts nix-prefetch-git
+import argparse
+import base64
+import collections
+import hashlib
+import json
+import os
+import subprocess
+import tempfile
+import urllib.request
+
+
+REGISTRY_ENDPOINT = 'https://devtools-registry.s3.yandex.net'
+
+PLATFORMS_MAP = {
+    "x86_64-darwin": "darwin",
+    "aarch64-darwin": "darwin-arm64",
+    "x86_64-linux": "linux",
+    "aarch64-linux": "linux-aarch64",
+}
+
+
+def remote_sha256(url):
+    remote = urllib.request.urlopen(url)
+    hash = hashlib.sha256()
+
+    while True:
+        data = remote.read(4096)
+
+        if not data:
+            break
+
+        hash.update(data)
+
+    return base64.b64encode(hash.digest()).decode()
+
+
+class Tools:
+    def __init__(self):
+        self.tools = collections.defaultdict(dict)
+
+    def try_add(self, platform, name, resource):
+        if not resource.startswith('sbr:'):
+            return
+
+        sbr = resource.removeprefix('sbr:')
+        url = f'{REGISTRY_ENDPOINT}/{sbr}'
+        self.tools[platform][name] = {
+            'sbr': sbr,
+            'url': url,
+            'hash': f'sha256-{remote_sha256(url)}',
+        }
+
+
+if __name__ == '__main__':
+    parser = argparse.ArgumentParser()
+    parser.add_argument('--platforms', nargs='+', required=True)
+    parser.add_argument('--targets', nargs='+', required=True)
+    parser.add_argument('--repository', required=True)
+    parser.add_argument('--output', required=True)
+    args = parser.parse_args()
+
+    revision = subprocess.run(
+        f"list-git-tags --url={args.repository} | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+' | sort -V | tail -n1",
+        shell=True,
+        check=True,
+        stdout=subprocess.PIPE,
+    ).stdout.decode().splitlines()[0]
+
+    tools = Tools()
+
+    with tempfile.TemporaryDirectory() as tmp:
+        subprocess.run(['git', 'clone', "--depth", "1", "--branch", revision, args.repository, tmp], check=True)
+
+        ya = os.path.join(tmp, 'ya')
+
+        resources = json.loads(subprocess.run(
+            [ya, 'make', '-G', '-j0'] + args.targets,
+            cwd=tmp,
+            check=True,
+            stdout=subprocess.PIPE,
+        ).stdout)['conf']['resources']
+
+        for resource in resources:
+            if 'resource' in resource:
+                for platform in args.platforms:
+                    tools.try_add(platform, resource['pattern'], resource['resource'])
+            elif 'resources' in resource:
+                for platform in args.platforms:
+                    entry = next(filter(lambda platform_resource: platform_resource['platform'].lower() == PLATFORMS_MAP[platform], resource['resources']))
+                    tools.try_add(platform, resource['pattern'], entry['resource'])
+
+        for platform in args.platforms:
+            resource = subprocess.run(
+                [ya, 'tool', 'ymake', '--platform', PLATFORMS_MAP[platform], '--get-resource-id'],
+                cwd=tmp,
+                check=True,
+                stdout=subprocess.PIPE,
+            ).stdout.decode().splitlines()[0]
+            tools.try_add(platform, 'YMAKE', resource)
+
+        with open(ya, 'r', encoding='utf-8') as f:
+            ya_text = f.read()
+            ya_map_text = ya_text[ya_text.index('PLATFORM_MAP = ')+15:ya_text.index('# End of mapping')]
+            ya_map = eval(ya_map_text, {'REGISTRY_ENDPOINT': REGISTRY_ENDPOINT})
+
+            for platform in args.platforms:
+                tools.try_add(platform, 'YA', 'sbr:' + ya_map['data'][PLATFORMS_MAP[platform]]['urls'][0].removeprefix(f'{REGISTRY_ENDPOINT}/'))
+
+    hash = subprocess.run(
+        f"nix hash convert --hash-algo sha256 --to sri $(nix-prefetch-git --url {args.repository} --quiet --rev {revision} | jq -r '.sha256')",
+        shell=True,
+        check=True,
+        stdout=subprocess.PIPE,
+    ).stdout.decode().splitlines()[0]
+
+    with open(args.output, 'w', encoding='utf-8') as f:
+        json.dump(
+            {
+                'version': revision[1:],
+                'hash': hash,
+                'tools': tools.tools,
+            },
+            f,
+            indent=2
+        )
+        f.write('\n')
