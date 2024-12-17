From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] music-assistant: prevent interactive dependency resolution
Date: Tue, 17 Dec 2024 01:27:20 +0000
Message-ID: <365751.patch.7f7f1b40cbcd@nixpkgs.nixlore.dev>
In-Reply-To: <365751@nixpkgs.nixlore.dev>
References: <365751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365751/commits/7f7f1b40cbcde9f952fb6a54301438e30e5dd593
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../music-assistant/dont-install-deps.patch   | 36 +++++++++++++++++++
 pkgs/by-name/mu/music-assistant/package.nix   |  3 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mu/music-assistant/dont-install-deps.patch

diff --git a/pkgs/by-name/mu/music-assistant/dont-install-deps.patch b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
new file mode 100644
index 000000000000..d8a420ae0d92
--- /dev/null
+++ b/pkgs/by-name/mu/music-assistant/dont-install-deps.patch
@@ -0,0 +1,36 @@
+diff --git a/music_assistant/server/helpers/util.py b/music_assistant/server/helpers/util.py
+index 3d342b73..a395fb46 100644
+--- a/music_assistant/server/helpers/util.py
++++ b/music_assistant/server/helpers/util.py
+@@ -117,30 +117,11 @@ async def load_provider_module(domain: str, requirements: list[str]) -> Provider
+     def _get_provider_module(domain: str) -> ProviderModuleType:
+         return importlib.import_module(f".{domain}", "music_assistant.server.providers")
+ 
+-    # ensure module requirements are met
+-    for requirement in requirements:
+-        if "==" not in requirement:
+-            # we should really get rid of unpinned requirements
+-            continue
+-        package_name, version = requirement.split("==", 1)
+-        installed_version = await get_package_version(package_name)
+-        if installed_version == "0.0.0":
+-            # ignore editable installs
+-            continue
+-        if installed_version != version:
+-            await install_package(requirement)
+-
+     # try to load the module
+     try:
+         return await asyncio.to_thread(_get_provider_module, domain)
+     except ImportError:
+-        # (re)install ALL requirements
+-        for requirement in requirements:
+-            await install_package(requirement)
+-    # try loading the provider again to be safe
+-    # this will fail if something else is wrong (as it should)
+-    return await asyncio.to_thread(_get_provider_module, domain)
+-
++        raise RuntimeError(f"Missing dependencies for provider {domain}.")
+ 
+ def create_tempfile():
+     """Return a (named) temporary file."""
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index a019ad7b22fa..ebbd057f138a 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -43,6 +43,9 @@ python.pkgs.buildPythonApplication rec {
       ffmpeg = "${lib.getBin ffmpeg-headless}/bin/ffmpeg";
       ffprobe = "${lib.getBin ffmpeg-headless}/bin/ffprobe";
     })
+
+    # Disable interactive dependency resolution, which clashes with the immutable Python environment
+    ./dont-install-deps.patch
   ];
 
   postPatch = ''
