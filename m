From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tasmota: init at 14.4.1
Date: Wed, 01 Jan 2025 13:05:26 +0000
Message-ID: <369949.patch.5fb577568f04@nixpkgs.nixlore.dev>
In-Reply-To: <369949@nixpkgs.nixlore.dev>
References: <369949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369949/commits/5fb577568f04f67400f99d254397ab4dc8de4245
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to build tasmota with IPv6 support for an esp8266, so I ended
up packaging it.

The efforts blew out of proportion. I ended up writing an update script
that could almost be a generic platformio2nix if it was improved a bit
more. Though I wasted enough time on this for now.

`pkgs.tasmota` is built for esp8266 as this is the upstream's default
configuration.

Flavors for other esp's, are exposed under
`pkgs.tasmota.flavors.{flavor}`, like for example: `flavors.tasmota32`
for esp32, or `flavors.tasmota32c3` for esp32c3.

Currently the toolchain is pulled as binaries via platformio only for
x86_64-linux, therefore builds on any other platform are not yet
supported. That could be fixed by improving the update script more, or
even better, package all the dependencies properly in nixpkgs to build
from source. But I leave that to someone else.

The 2nix mechanism currently relies on running `platformio pkgs install`
and then copying the `.piopm` files which contain json metadata into
nixpkgs. During build time, those are merged again with the nix fetched
sources to make platformio happy. This is a bit hacky, but it works for
now.
---
 pkgs/by-name/ta/tasmota/generic.nix | 147 ++++++++++++++++
 pkgs/by-name/ta/tasmota/package.nix |  20 +++
 pkgs/by-name/ta/tasmota/update.py   | 262 ++++++++++++++++++++++++++++
 3 files changed, 429 insertions(+)
 create mode 100644 pkgs/by-name/ta/tasmota/generic.nix
 create mode 100644 pkgs/by-name/ta/tasmota/package.nix
 create mode 100755 pkgs/by-name/ta/tasmota/update.py

diff --git a/pkgs/by-name/ta/tasmota/generic.nix b/pkgs/by-name/ta/tasmota/generic.nix
new file mode 100644
index 000000000000..e865ad51abea
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/generic.nix
@@ -0,0 +1,147 @@
+{
+  coreutils,
+  fetchFromGitHub,
+  fetchzip,
+  jq,
+  lib,
+  nix,
+  platformio,
+  python3,
+  runCommand,
+  stdenv,
+  writers,
+
+  # tasmota flavor
+  flavor ? "tasmota",
+  flavors, # needed, because some flavors depend on others
+  # enabling ipv6 support via this flag only affects flavors prefixed with 'tasmota-'
+  # 'tasmote32-' flavors already have ipv6 support enabled
+  withIPv6 ? false,
+  buildFlags ? [ ],
+}:
+let
+  hashes = lib.importJSON ./hashes.json;
+  # extract prefix of flave, like 'tasmote32s3' in 'tasmote32s3-webcam'
+  flavorPrefix =
+    let
+      match = lib.match "(.*)-.*" flavor;
+    in
+    if match == null then flavor else lib.head match;
+  sources = {
+    platforms = lib.flip lib.mapAttrs hashes.platforms (
+      name: hash: fetchzip { inherit (hashes.platforms.${name}) hash url; }
+    );
+    packages = lib.flip lib.mapAttrs hashes.packages (
+      name: hash:
+      fetchzip (
+        {
+          inherit (hashes.packages.${name}) hash url;
+        }
+        // {
+          tool-esptoolpy.stripRoot = false;
+          toolchain-riscv32-esp.stripRoot = false;
+          toolchain-xtensa.stripRoot = false;
+          toolchain-xtensa-esp-elf.stripRoot = false;
+          tool-mklittlefs.stripRoot = false;
+          tool-riscv32-esp-elf-gdb.stripRoot = false;
+          tool-scons.stripRoot = false;
+          tool-xtensa-esp-elf-gdb.stripRoot = false;
+        }
+        .${name} or { }
+      )
+    );
+  };
+  platformioDir = runCommand "platformio-dir" { } ''
+    mkdir -p $out/{packages,platforms}
+    ${lib.concatMapStringsSep "\n" (name: ''
+      cp -r ${sources.platforms.${name}} $out/platforms/${name}
+    '') (lib.attrNames sources.platforms)}
+    ${lib.concatMapStringsSep "\n" (name: ''
+      cp -r ${sources.packages.${name}} $out/packages/${name}
+    '') (lib.attrNames sources.packages)}
+    chmod +w -R $out
+    # vendor .piopm files
+    for platform in $out/platforms/*/; do
+      cp ${./.platformio}/platforms/$(basename $platform)/.piopm $out/platforms/$(basename $platform)/
+    done
+    for package in $out/packages/*/; do
+      cp ${./.platformio}/packages/$(basename $package)/.piopm $out/packages/$(basename $package)/
+    done
+  '';
+in
+stdenv.mkDerivation (finalAttrs: {
+  name = "tasmota-${flavor}";
+  version = "14.4.1";
+  src = fetchFromGitHub {
+    owner = "arendst";
+    repo = "Tasmota";
+    rev = "v${finalAttrs.version}";
+    # TODO: platformio needs update before we can build 14.0.0
+    sha256 = "sha256-xfGWDyWNmuYFPisx1fkLJSrb6ZIouG7DGWNTqWCY2oo="; # 14.4.1
+  };
+  nativeBuildInputs = [
+    jq
+    platformio
+    python3
+    python3.pkgs.tasmota-metrics
+    python3.pkgs.pyyaml
+  ];
+  PLATFORMIO_BUILD_FLAGS = lib.concatStringsSep " " (
+    buildFlags
+    ++ lib.optionals withIPv6 [
+      "-DUSE_IPV6"
+      "-DPIO_FRAMEWORK_ARDUINO_LWIP2_IPV6_HIGHER_BANDWIDTH"
+    ]
+  );
+  buildPhase = ''
+    echo "populating ./.platformio directory"
+    cp -r ${platformioDir} ./.platformio
+    chmod -R +w ./.platformio
+
+    # tasmota for esp8266 wants a different esptoolpy version,
+    # let's patch that requirement to match the version that we fetched
+    cat ./.platformio/platforms/espressif8266/platform.json \
+      | jq '.packages."tool-esptoolpy".version = "${hashes.packages.tool-esptoolpy.url}"' \
+      > ./.platformio/platforms/espressif8266/platform.json.tmp
+    mv ./.platformio/platforms/espressif8266/{platform.json.tmp,platform.json}
+
+    export PLATFORMIO_CORE_DIR=$(realpath ./.platformio)
+    mkdir -p variants/tasmota
+    ${
+      # some flavors depend on their own safeboot variant
+      #   see: https://tasmota.github.io/docs/Safeboot/
+      # if there is a safeboot variant for the current flavor, build it first
+      if !lib.hasSuffix "-safeboot" flavor && flavors ? "${flavorPrefix}-safeboot" then
+        ''
+          cp ${flavors."${flavorPrefix}-safeboot"}/* variants/tasmota/
+        ''
+      else
+        ""
+    }
+    platformio run -e ${flavor}
+  '';
+  installPhase = ''
+    mkdir $out
+    mv build_output/firmware/* $out/
+  '';
+  passthru.updateScript = writers.writePython3 "update-tasmota.py" {
+    makeWrapperArgs = [
+      "--set"
+      "PATH"
+      (lib.makeBinPath ([
+        coreutils
+        nix
+        platformio
+      ]))
+    ];
+  } ./update.py;
+  passthru.flavors = flavors;
+  meta = {
+    description = "Open source firmware for ESP devices";
+    longDescription = "Alternative firmware for ESP8266 and ESP32 based devices with easy configuration using webUI, OTA updates, automation using timers or rules, expandability and entirely local control over MQTT, HTTP, Serial or KNX";
+    homepage = "https://tasmota.github.io/docs/";
+    license = lib.licenses.gpl3;
+    maintainers = with stdenv.lib.maintainers; [ davhau ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/ta/tasmota/package.nix b/pkgs/by-name/ta/tasmota/package.nix
new file mode 100644
index 000000000000..65bfa3516ad3
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/package.nix
@@ -0,0 +1,20 @@
+{
+  callPackage,
+  lib,
+  recurseIntoAttrs,
+}:
+let
+  flavors = lib.importJSON ./flavors.json;
+
+  flavorPackages = lib.genAttrs flavors (
+    flavor:
+    callPackage ./generic.nix {
+      inherit flavor;
+      flavors = flavorPackages;
+    }
+  );
+in
+# No need to build all the different flavors on hydra.
+# custom flavors can be built via:
+#   tasmota.flavors.{flavor}
+flavorPackages.tasmota
diff --git a/pkgs/by-name/ta/tasmota/update.py b/pkgs/by-name/ta/tasmota/update.py
new file mode 100755
index 000000000000..6348c736c8cd
--- /dev/null
+++ b/pkgs/by-name/ta/tasmota/update.py
@@ -0,0 +1,262 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i python3 -p nix nix-prefetch-github platformio python3
+
+from pathlib import Path
+import argparse
+import json
+import os
+import shutil
+import subprocess as sp
+import sys
+import tempfile
+import urllib.request
+
+
+def run(cmd, *args, check=True, **kwargs):
+    print(f"running command: {' '.join(list(map(str, cmd)))}", file=sys.stderr)
+    return sp.run(cmd, *args, **kwargs, check=check)
+
+
+def latest_tag():
+    req = urllib.request.urlopen(
+        "https://api.github.com/repos/arendst/Tasmota/releases/latest"
+    ).read()
+    return json.loads(req)["tag_name"]
+
+
+def fetch_source(repo, tag):
+    if repo.exists():
+        run(["git", "fetch", "--all"], cwd=repo)
+        run(["git", "checkout", tag], cwd=repo)
+    else:
+        run(["git", "clone", "https://github.com/arendst/Tasmota", repo])
+        run(["git", "checkout", tag], cwd=repo)
+
+
+def source_info(tag):
+    print(
+        f"fetching source info for tag {tag}",
+    )
+    return json.loads(
+        run(
+            [
+                "nix-prefetch-github",
+                "arendst",
+                "Tasmota",
+                "--json",
+                "--rev",
+                tag,
+            ],
+            capture_output=True,
+        ).stdout
+    )
+
+
+def package_attrs(attr_path):
+    nixpkgs_path = "."
+    return json.loads(sp.run(
+        [
+            "nix",
+            "--extra-experimental-features", "nix-command",
+            "eval",
+            "--json",
+            "--file", nixpkgs_path,
+            "--apply", """p: {
+            dir = builtins.dirOf p.meta.position;
+            version = p.version;
+            sourceHash = p.src.outputHash;
+            }""",
+            "--",
+            attr_path,
+        ],
+        stdout=sp.PIPE,
+        text=True,
+        check=True,
+    ).stdout)
+
+
+def patch_nix_file(tag, source_hash, package_attrs):
+    file = Path(package_attrs["dir"] + "/generic.nix")
+    old_version = package_attrs["version"]
+    old_hash = package_attrs["sourceHash"]
+    new_text = file.read_text().replace(old_version, tag).replace(old_hash, source_hash)
+    file.write_text(new_text)
+
+
+def sort_dict(d):
+    return {k: d[k] for k in sorted(d)}
+
+
+def get_url_from_piopm(piopm_data):
+    if "uri" in piopm_data["spec"] and piopm_data["spec"]["uri"]:
+        return piopm_data["spec"]["uri"]
+    name = piopm_data["name"]
+    version = piopm_data["version"]
+    type_ = piopm_data["type"]
+    owner = piopm_data["spec"]["owner"]
+    # TODO: compute for more systems
+    system = "linux_x86_64"
+    req = urllib.request.urlopen(
+        f"https://api.registry.platformio.org/v3/packages/{owner}/{type_}/"
+        f"{name}"
+    )
+    data = json.loads(req.read())
+    release = next(filter(lambda v: v["name"] == version, data["versions"]))
+    files_for_system =\
+        list(filter(lambda f: (
+            system in f["system"]
+            if isinstance(f["system"], list)
+            else f["system"] == system
+        ), release["files"]))
+    if files_for_system:
+        file = files_for_system[0]
+    else:
+        file = next(filter(lambda f: f["system"] == "*", release["files"]))
+    return file["download_url"]
+
+
+def get_hash(url):
+    sha256 = (
+        run(["nix-prefetch-url", url, "--unpack"], capture_output=True)
+        .stdout.decode()
+        .strip()
+    )
+    return f"sha256:{sha256}"
+
+
+def get_flavors():
+    # providing an invalid environment returns the list of all environments
+    error = (
+        run(
+            ["platformio", "run", "--environment", "foo"],
+            capture_output=True,
+            check=False,
+        )
+        .stderr.decode()
+        .strip()
+    )
+    names = error.partition("Valid names are '")[2][:-1]
+    flavors = names.split(", ")
+    return sorted(flavors)
+
+
+def parse_args():
+    parser = argparse.ArgumentParser()
+    parser.add_argument(
+        "--source",
+        type=str,
+        help="path to the source directory to copy from instead of fetching",
+    )
+    parser.add_argument(
+        "--temp-dir",
+        type=str,
+        help=\
+            "override temporary working directory. Useful for debugging",
+    )
+    args = parser.parse_args()
+    return args
+
+
+args = parse_args()
+
+with tempfile.TemporaryDirectory() as tmpdir:
+    if args.temp_dir:
+        tmpdir = Path(args.temp_dir)
+        tmpdir.mkdir(exist_ok=True)
+    nix_attrs = package_attrs("tasmota")
+    package_dir = Path(nix_attrs["dir"])
+    temp = Path(tmpdir)
+    platformio_dir = temp / ".platformio"
+    os.environ["PLATFORMIO_CORE_DIR"] = str(platformio_dir)
+    # get latest tag
+    tag = latest_tag()
+    # fetch or copy the source
+    if args.source:
+        run(["cp", "-r", args.source, temp / "src"])
+    else:
+        fetch_source(temp / "src", tag)
+    os.chdir(temp / "src")
+    run(["chmod", "-R", "+w", temp])
+    # write flavors.json
+    with open(package_dir / "flavors.json", "w") as f:
+        json.dump(get_flavors(), f, indent=2)
+        f.write("\n")
+    # install packages to later extract .piopm files from
+    # only install for espressif32, and hope that the deps for expressif8266 are the same
+    # (they aren,'t, which is why we need to override the esptool version later)
+    # run(["platformio", "pkg", "install", "--platform", "espressif32"])
+    # Not sure exactly what is fetched without passing any arguments, but it seems to work
+    run(["platformio", "pkg", "install"])
+    packages, platforms = {}, {}
+    for platform in platformio_dir.glob("platforms/*"):
+        with open(platform / ".piopm", "r") as f:
+            platforms[platform.name] = json.load(f)
+    for package in platformio_dir.glob("packages/*"):
+        with open(package / ".piopm", "r") as f:
+            packages[package.name] = json.load(f)
+    # gather all urls and hashes from packages
+    if not (package_dir / "hashes.json").exists():
+        hashes_prev = dict(packages={}, platforms={})
+    else:
+        with open(package_dir / "hashes.json", "r") as f:
+            hashes_prev = json.load(f)
+    # update the hashes.json file with the metadata gathered from the .piopm files
+    # keep the old hashes, wherever the URL did not change to avoid unnecessary re-hashing
+    hashes = dict(packages={}, platforms={})
+    for name, package in packages.items():
+        url = get_url_from_piopm(package)
+        if name in hashes_prev["packages"] and hashes_prev["packages"][name]["url"] == url:
+            hashes["packages"][name] = hashes_prev["packages"][name]
+            continue
+        url = get_url_from_piopm(package)
+        if url:
+            hashes["packages"][name] = dict(
+                hash=get_hash(url),
+                url=url,
+            )
+            hashes["packages"] = sort_dict(hashes["packages"])
+    for name, platform in platforms.items():
+        url = get_url_from_piopm(platform)
+        if name in hashes_prev["platforms"] and hashes_prev["platforms"][name]["url"] == url:
+            hashes["platforms"][name] = hashes_prev["platforms"][name]
+            continue
+        url = get_url_from_piopm(platform)
+        if url:
+            hashes["platforms"][name] = dict(
+                hash=get_hash(url),
+                url=url,
+            )
+            hashes["platforms"] = sort_dict(hashes["platforms"])
+    with open(package_dir / "hashes.json", "w") as f:
+        json.dump(hashes, f, indent=2)
+        f.write("\n")
+    # copy .piopm files to package dir
+    # these need to be kept for the nix build to work
+    # Potentially this could be generated in the future, but there is additional
+    # metadata in the .piopm files that I don't know how to get.
+    shutil.rmtree(package_dir / ".platformio" / "packages")
+    for package in platformio_dir.glob("packages/*"):
+        target = (
+            package_dir / ".platformio" / "packages" / package.name / ".piopm"
+        )
+        target.parent.mkdir(parents=True, exist_ok=True)
+        with open(package / ".piopm", "r") as f, open(target, "w") as t:
+            json.dump(json.load(f), t, indent=2)
+            t.write("\n")
+    for platform in platformio_dir.glob("platforms/*"):
+        target = (
+            package_dir
+            / ".platformio"
+            / "platforms"
+            / platform.name
+            / ".piopm"
+        )
+        target.parent.mkdir(parents=True, exist_ok=True)
+        with open(platform / ".piopm", "r") as f, open(target, "w") as t:
+            json.dump(json.load(f), t, indent=2)
+            t.write("\n")
+    # update nix expression
+    source_hash = source_info(tag)["hash"]
+    new_version = tag.removeprefix("v")
+    print(f"updating nix code")
+    patch_nix_file(new_version, source_hash, nix_attrs)
