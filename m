From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/marytts: add tests
Date: Mon, 28 Oct 2024 16:50:53 +0000
Message-ID: <351933.patch.3783c146cc14@nixpkgs.nixlore.dev>
In-Reply-To: <351933@nixpkgs.nixlore.dev>
References: <351933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351933/commits/3783c146cc1418524f293cede92221bf9490ec91
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/marytts.nix   | 87 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 nixos/tests/marytts.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fae441d28e20..3fb4413bda34 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -577,6 +577,7 @@ in {
   mailman = handleTest ./mailman.nix {};
   man = handleTest ./man.nix {};
   mariadb-galera = handleTest ./mysql/mariadb-galera.nix {};
+  marytts = handleTest ./marytts.nix {};
   mastodon = pkgs.recurseIntoAttrs (handleTest ./web-apps/mastodon { inherit handleTestOn; });
   pixelfed = discoverTests (import ./web-apps/pixelfed { inherit handleTestOn; });
   mate = handleTest ./mate.nix {};
diff --git a/nixos/tests/marytts.nix b/nixos/tests/marytts.nix
new file mode 100644
index 000000000000..4c80cf5cc4e1
--- /dev/null
+++ b/nixos/tests/marytts.nix
@@ -0,0 +1,87 @@
+import ./make-test-python.nix (
+  { lib, ... }:
+  let
+    port = 59126;
+  in
+  {
+    name = "marytts";
+    meta.maintainers = with lib.maintainers; [ pluiedev ];
+
+    nodes.machine =
+      { pkgs, ... }:
+      {
+        networking.firewall.enable = false;
+        networking.useDHCP = false;
+
+        services.marytts = {
+          enable = true;
+          inherit port;
+
+          voices = [
+            (pkgs.fetchzip {
+              url = "https://github.com/marytts/voice-bits1-hsmm/releases/download/v5.2/voice-bits1-hsmm-5.2.zip";
+              hash = "sha256-1nK+qZxjumMev7z5lgKr660NCKH5FDwvZ9sw/YYYeaA=";
+            })
+          ];
+
+          userDictionaries = [
+            (pkgs.writeTextFile {
+              name = "userdict-en_US.txt";
+              destination = "/userdict-en_US.txt";
+              text = ''
+                amogus | @ - ' m @U - g @ s
+                Nixpkgs | n I k s - ' p { - k @ - dZ @ s
+              '';
+            })
+          ];
+        };
+      };
+
+    testScript = ''
+      from xml.etree import ElementTree
+      from urllib.parse import urlencode
+
+      machine.wait_for_unit("marytts.service")
+
+      with subtest("Checking health of MaryTTS server"):
+        machine.wait_for_open_port(${toString port})
+        assert 'Mary TTS server' in machine.succeed("curl 'localhost:${toString port}/version'")
+
+      with subtest("Generating example MaryXML"):
+        query = urlencode({
+          'datatype': 'RAWMARYXML',
+          'locale': 'en_US',
+        })
+        xml = machine.succeed(f"curl 'localhost:${toString port}/exampletext?{query}'")
+        root = ElementTree.fromstring(xml)
+        text = " ".join(root.itertext()).strip()
+        assert text == "Welcome to the world of speech synthesis!"
+
+      with subtest("Detecting custom voice"):
+        assert "bits1-hsmm" in machine.succeed("curl 'localhost:${toString port}/voices'")
+
+      with subtest("Finding user dictionary"):
+        query = urlencode({
+          'INPUT_TEXT': 'amogus',
+          'INPUT_TYPE': 'TEXT',
+          'OUTPUT_TYPE': 'PHONEMES',
+          'LOCALE': 'en_US',
+        })
+        phonemes = machine.succeed(f"curl 'localhost:${toString port}/process?{query}'")
+        phonemes_tree = ElementTree.fromstring(phonemes)
+        print([i.get('ph') for i in phonemes_tree.iter('{http://mary.dfki.de/2002/MaryXML}t')])
+        assert ["@ - ' m @U - g @ s"] == [i.get('ph') for i in phonemes_tree.iter('{http://mary.dfki.de/2002/MaryXML}t')]
+
+      with subtest("Synthesizing"):
+        query = urlencode({
+          'INPUT_TEXT': 'Nixpkgs is a collection of over 100,000 software packages that can be installed with the Nix package manager.',
+          'INPUT_TYPE': 'TEXT',
+          'OUTPUT_TYPE': 'AUDIO',
+          'AUDIO': 'WAVE_FILE',
+          'LOCALE': 'en_US',
+        })
+        machine.succeed(f"curl 'localhost:${toString port}/process?{query}' -o ./audio.wav")
+        machine.copy_from_vm("./audio.wav")
+    '';
+  }
+)
