From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] galene-stream: init at 0.2.0
Date: Fri, 09 May 2025 12:29:51 +0000
Message-ID: <405556.patch.22d58bfb4d58@nixpkgs.nixlore.dev>
In-Reply-To: <405556@nixpkgs.nixlore.dev>
References: <405556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405556/commits/22d58bfb4d5854d16bd55dac732de95e7b8d253e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene-stream/package.nix | 79 +++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ga/galene-stream/package.nix

diff --git a/pkgs/by-name/ga/galene-stream/package.nix b/pkgs/by-name/ga/galene-stream/package.nix
new file mode 100644
index 000000000000..b48b0664c161
--- /dev/null
+++ b/pkgs/by-name/ga/galene-stream/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gitUpdater,
+  galene,
+  gobject-introspection,
+  gst_all_1,
+  libnice,
+  wrapGAppsHook3,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "galene-stream";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "erdnaxe";
+    repo = "galene-stream";
+    tag = "${version}";
+    hash = "sha256-3TdU3vBVuFle+jon2oJLa/rTLIiwYkvzscTDbMEXD1Q=";
+  };
+
+  # When insecure is enabled on both galene and galene-stream, passing the ssl_context with certificate checking disabled when trying to open a websocket connection to ws:// errors out, because no ssl_context is expected to be passed for an SSL-less websocket like that
+  # When --insecure in galene-stream, don't pass ssl_context here
+  # TODO: How does this interact with a galene with insecure disabled? Expecting endpoint there to be wss://. Might need more sophisticated patch.
+  postPatch = ''
+    substituteInPlace galene_stream/galene.py \
+      --replace-fail 'await websockets.connect(status["endpoint"], ssl=ssl_context)' 'await websockets.connect(status["endpoint"], ssl=None if self.insecure else ssl_context)'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gobject-introspection
+    wrapGAppsHook3
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  buildInputs =
+    [
+      libnice # libgstnice.so
+    ]
+    ++ (with gst_all_1; [
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly # libgstx264.so
+    ]);
+
+  dependencies = with python3Packages; [
+    pygobject3
+    websockets
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Gateway to send UDP, RTMP, SRT or RIST streams to Galène videoconference server";
+    homepage = "https://github.com/erdnaxe/galene-stream";
+    changelog = "https://github.com/erdnaxe/galene-stream/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    inherit (galene.meta) maintainers;
+  };
+}
