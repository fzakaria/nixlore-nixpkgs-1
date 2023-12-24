From: "gaykitty" <126119280+gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sync-music: init at 0.5.0
Date: Sun, 24 Dec 2023 18:04:55 +0000
Message-ID: <276515.patch.470a851f58b0@nixpkgs.nixlore.dev>
In-Reply-To: <276515@nixpkgs.nixlore.dev>
References: <276515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276515/commits/470a851f58b07f73be80283e0d42b503a6eaffaa
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sync-music/package.nix        | 52 +++++++++++++++++++
 .../sy/sync-music/uppercase_mp3_tags.patch    | 23 ++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/sy/sync-music/package.nix
 create mode 100644 pkgs/by-name/sy/sync-music/uppercase_mp3_tags.patch

diff --git a/pkgs/by-name/sy/sync-music/package.nix b/pkgs/by-name/sy/sync-music/package.nix
new file mode 100644
index 000000000000..47a886f5c4c2
--- /dev/null
+++ b/pkgs/by-name/sy/sync-music/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, python3Packages
+, fetchFromGitHub
+, ffmpeg
+, mutagen
+}:
+
+python3Packages.buildPythonPackage rec {
+  pname = "sync-music";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fetzerch";
+    repo = "sync_music";
+    rev = "v${version}";
+    hash = "sha256-8vDSTaTQvdADTSxbfSxgCDsFbGPD5RtQGURv3LTwGXQ=";
+  };
+
+  patches = [
+    ./uppercase_mp3_tags.patch # Fixes uppercase replaygain metadat bug https://github.com/fetzerch/sync_music/pull/18
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.mutagen
+    python3Packages.pbr
+    python3Packages.setuptools
+    ffmpeg
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    python3Packages.tox
+    python3Packages.pytest-mock
+    ffmpeg
+  ];
+
+  # Manually set version because prb wants to get it from the git
+  # upstream repository (and we are installing from tarball instead)
+  env.PBR_VERSION = version;
+
+  setuptoolsCheckPhase = "true";
+
+  meta = with lib; {
+    description = " Sync music library to external devices";
+    homepage = "https://github.com/fetzerch/sync_music";
+    changelog = "https://github.com/fetzerch/sync_music/releases/tag/${src.rev}";
+    mainProgram = "sync_music";
+    maintainers = [ maintainers.gaykitty ];
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/by-name/sy/sync-music/uppercase_mp3_tags.patch b/pkgs/by-name/sy/sync-music/uppercase_mp3_tags.patch
new file mode 100644
index 000000000000..a837b66c4774
--- /dev/null
+++ b/pkgs/by-name/sy/sync-music/uppercase_mp3_tags.patch
@@ -0,0 +1,23 @@
+diff --git a/sync_music/replaygain.py b/sync_music/replaygain.py
+index 4ea2662..5dc021d 100644
+--- a/sync_music/replaygain.py
++++ b/sync_music/replaygain.py
+@@ -62,8 +62,16 @@ class ReplayGain:
+         tag_type = "album" if album_gain else "track"
+         try:
+             if isinstance(in_file, mutagen.mp3.MP3):
+-                gain = in_file.tags[f"TXXX:replaygain_{tag_type}_gain"].text[0]
+-                peak = in_file.tags[f"TXXX:replaygain_{tag_type}_peak"].text[0]
++                gain_tag = f"TXXX:replaygain_{tag_type}_gain"
++                peak_tag = f"TXXX:replaygain_{tag_type}_peak"
++                if gain_tag in in_file.tags:
++                    gain = in_file.tags[gain_tag].text[0]
++                else:
++                    gain = in_file.tags[gain_tag.upper()].text[0]
++                if peak_tag in in_file.tags:
++                    peak = in_file.tags[peak_tag].text[0]
++                else:
++                    peak = in_file.tags[peak_tag.upper()].text[0]
+             elif isinstance(in_file, (mutagen.flac.FLAC, mutagen.oggvorbis.OggVorbis)):
+                 gain = in_file.tags[f"replaygain_{tag_type}_gain"][0]
+                 peak = in_file.tags[f"replaygain_{tag_type}_peak"][0]
