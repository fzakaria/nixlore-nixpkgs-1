From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rebels-in-the-sky: init at 1.0.29
Date: Fri, 28 Feb 2025 16:30:02 +0000
Message-ID: <385836.patch.35f207236894@nixpkgs.nixlore.dev>
In-Reply-To: <385836@nixpkgs.nixlore.dev>
References: <385836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385836/commits/35f20723689424d330a930985e5836d9747d5ee6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../re/rebels-in-the-sky/disable-radio.patch  | 25 ++++++
 pkgs/by-name/re/rebels-in-the-sky/package.nix | 88 +++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/re/rebels-in-the-sky/disable-radio.patch
 create mode 100644 pkgs/by-name/re/rebels-in-the-sky/package.nix

diff --git a/pkgs/by-name/re/rebels-in-the-sky/disable-radio.patch b/pkgs/by-name/re/rebels-in-the-sky/disable-radio.patch
new file mode 100644
index 000000000000..250d678bed18
--- /dev/null
+++ b/pkgs/by-name/re/rebels-in-the-sky/disable-radio.patch
@@ -0,0 +1,25 @@
+diff --git a/assets/data/stream_data.json b/assets/data/stream_data.json
+index c049ec7..fe51488 100644
+--- a/assets/data/stream_data.json
++++ b/assets/data/stream_data.json
+@@ -1,18 +1 @@
+-[
+-    {
+-        "name": "Radio Frittura",
+-        "url_string": "https://radio.frittura.org/frittura.ogg"
+-    },
+-    {
+-        "name": "Matt Johnson radio",
+-        "url_string": "https://us2.internet-radio.com/proxy/mattjohnsonradio?mp=/stream"
+-    },
+-    {
+-        "name" : "Lofi 24/7",
+-        "url_string": "http://usa9.fastcast4u.com/proxy/jamz?mp=/1"
+-    },
+-    {
+-        "name" : "Radio Sarajevo",
+-        "url_string": "https://cast2.asurahosting.com/proxy/balkanhi/stream"
+-    }
+-]
+\ No newline at end of file
++[]
diff --git a/pkgs/by-name/re/rebels-in-the-sky/package.nix b/pkgs/by-name/re/rebels-in-the-sky/package.nix
new file mode 100644
index 000000000000..7f6cbe16c746
--- /dev/null
+++ b/pkgs/by-name/re/rebels-in-the-sky/package.nix
@@ -0,0 +1,88 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  alsa-lib,
+  nix-update-script,
+  writableTmpDirAsHomeHook,
+  versionCheckHook,
+  withRadio ? false,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rebels-in-the-sky";
+  version = "1.0.29";
+
+  src = fetchFromGitHub {
+    owner = "ricott1";
+    repo = "rebels-in-the-sky";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rWBaD4nxSmr1RZRbc51Sz9Xl2Te2yv4HNuFqWj8KayM=";
+  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-ZRxq6/mgXZ33o1AEHnSOt4HJAI1y+F+ysVNvvbb9M28=";
+
+  patches =
+    lib.optionals (!withRadio) [
+      ./disable-radio.patch
+    ]
+    ++ [
+      # https://github.com/ricott1/rebels-in-the-sky/pull/25
+      (fetchpatch {
+        url = "https://github.com/ricott1/rebels-in-the-sky/commit/31778fee783637fe8af09f71754f35c5d15b800a.patch";
+        hash = "sha256-PO/aY+fB72gQpxE5eaIP/s4xevfQ/Ac1TH5ZEKwpw1I=";
+      })
+    ];
+
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      rustPlatform.bindgenHook
+    ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  nativeCheckInputs = [
+    # Save system tests write to home dir
+    writableTmpDirAsHomeHook
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/rebels";
+  versionCheckProgramArg = "--version";
+  # Darwin: "Error: Operation not permitted (os error 1)"
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "P2P terminal game about spacepirates playing basketball across the galaxy";
+    longDescription = ''
+      It's the year 2101. Corporations have taken over the world. The only way to be free is
+      to join a pirate crew and start plundering the galaxy. The only means of survival is
+      to play basketball.
+
+      Now it's your turn to go out there and make a name for yourself. Create your crew and
+      start wandering the galaxy in search of worthy basketball opponents.
+    '';
+    homepage = "https://frittura.org/";
+    changelog = "https://github.com/ricott1/rebels-in-the-sky/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      [ gpl3Only ]
+      # The original game soundtrack was generated using AI so its licensing is unclear.
+      # I couldn't find licensing information regarding other radio stations, so I'm
+      # assuming they're nonfree.
+      ++ lib.optionals withRadio [ unfree ];
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    mainProgram = "rebels";
+  };
+})
