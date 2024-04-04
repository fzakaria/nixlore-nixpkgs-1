From: "Hobr" <mail@hobr.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] patch
Date: Thu, 04 Apr 2024 18:07:26 +0000
Message-ID: <301606.patch.55bc3e565bf4@nixpkgs.nixlore.dev>
In-Reply-To: <301606@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606/commits/55bc3e565bf4ebc0cc8992bea4496cd10158fd82
X-GitHub-Login: Hobr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/aegisub/0001-bas-to-bs.patch        | 62 -------------------
 .../aegisub/0002-remove-git-version.patch     | 52 +++++++++++++---
 2 files changed, 45 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/video/aegisub/0001-bas-to-bs.patch

diff --git a/pkgs/applications/video/aegisub/0001-bas-to-bs.patch b/pkgs/applications/video/aegisub/0001-bas-to-bs.patch
deleted file mode 100644
index e98c1ed519b5..000000000000
--- a/pkgs/applications/video/aegisub/0001-bas-to-bs.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-diff --git a/README.md b/README.md
-index da928b0..f207637 100644
---- a/README.md
-+++ b/README.md
-@@ -97,7 +97,7 @@ Apart from the dependencies for the TSTools version, there are some additional d
- 
-    The following VapourSynth plugins are used by the default scripts set in the default configuration:
-    - [`lsmas`](https://github.com/AkarinVS/L-SMASH-Works): For LWLibavSource
--   - [`bas`](https://github.com/vapoursynth/bestaudiosource): For BestAudioSource
-+   - [`bs`](https://github.com/vapoursynth/bestsource): For BestSource
-    - [`wwxd`](https://github.com/dubhater/vapoursynth-wwxd) and [`scxvid`](https://github.com/dubhater/vapoursynth-scxvid) (depending on settings): For keyframe generation
- 
- 
-diff --git a/automation/vapoursynth/aegisub_vs.py b/automation/vapoursynth/aegisub_vs.py
-index 65449a4..16bfaf4 100644
---- a/automation/vapoursynth/aegisub_vs.py
-+++ b/automation/vapoursynth/aegisub_vs.py
-@@ -311,15 +311,15 @@ def get_keyframes(filename: str, clip: vs.VideoNode, fallback: str | List[int],
- def check_audio(filename: str, **kwargs: Any) -> bool:
-     """
-     Checks whether the given file has an audio track by trying to open it with
--    BestAudioSource. Requires the `bas` plugin to return correct results, but
-+    BestSource. Requires the `bs` plugin to return correct results, but
-     won't crash if it's not installed.
--    Additional keyword arguments are passed on to BestAudioSource.
-+    Additional keyword arguments are passed on to BestSource.
-     """
-     progress_set_message("Checking if the file has an audio track")
-     progress_set_indeterminate()
-     try:
--        ensure_plugin("bas", "BestAudioSource", "")
--        vs.core.bas.Source(source=filename, **kwargs)
-+        ensure_plugin("bs", "BestSource", "")
-+        vs.core.bs.Source(source=filename, **kwargs)
-         return True
-     except AttributeError:
-         pass
-diff --git a/src/libresrc/default_config.json b/src/libresrc/default_config.json
-index 240998f..b97431a 100644
---- a/src/libresrc/default_config.json
-+++ b/src/libresrc/default_config.json
-@@ -352,7 +352,7 @@
- 				"Aegisub Cache" : true
- 			},
- 			"VapourSynth" : {
--				"Default Script" : "# This default script will load an audio file using BestAudioSource.\n# It requires the `bas` plugin.\n\nimport vapoursynth as vs\nimport aegisub_vs as a\na.set_paths(locals())\n\na.ensure_plugin(\"bas\", \"BestAudioSource\", \"To use Aegisub's default audio loader, the `bas` plugin for VapourSynth must be installed\")\nvs.core.bas.Source(source=filename).set_output()"
-+				"Default Script" : "# This default script will load an audio file using BestSource.\n# It requires the `bs` plugin.\n\nimport vapoursynth as vs\nimport aegisub_vs as a\na.set_paths(locals())\n\na.ensure_plugin(\"bs\", \"BestSource\", \"To use Aegisub's default audio loader, the `bs` plugin for VapourSynth must be installed\")\nvs.core.bs.Source(source=filename).set_output()"
- 			}
- 		},
- 		"Avisynth" : {
-@@ -394,7 +394,7 @@
- 			},
- 			"VapourSynth" : {
- 				"Log Level": "Information",
--				"Default Script" : "# This default script will load a video file using LWLibavSource.\n# It requires the `lsmas` plugin.\n# See ?data/automation/vapoursynth/aegisub_vs.py for more information.\n\nimport vapoursynth as vs\nimport time\nimport aegisub_vs as a\na.set_paths(locals())\n\nclip, videoinfo = a.wrap_lwlibavsource(filename)\nclip.set_output()\n__aegi_timecodes = videoinfo[\"timecodes\"]\n__aegi_keyframes = videoinfo[\"keyframes\"]\n\n# Uncomment this line to make Aegisub look for a keyframes file for the video, or ask to detect keyframes on scene changes if no file was found.\n# You can also change the GenKeyframesMode. Valid values are NEVER, ALWAYS, and ASK.\n#__aegi_keyframes = a.get_keyframes(filename, clip, __aegi_keyframes, generate=a.GenKeyframesMode.ASK)\n\n# Check if the file has an audio track. This requires the `bas` plugin.\n__aegi_hasaudio = 1 if a.check_audio(filename) else 0"
-+				"Default Script" : "# This default script will load a video file using LWLibavSource.\n# It requires the `lsmas` plugin.\n# See ?data/automation/vapoursynth/aegisub_vs.py for more information.\n\nimport vapoursynth as vs\nimport time\nimport aegisub_vs as a\na.set_paths(locals())\n\nclip, videoinfo = a.wrap_lwlibavsource(filename)\nclip.set_output()\n__aegi_timecodes = videoinfo[\"timecodes\"]\n__aegi_keyframes = videoinfo[\"keyframes\"]\n\n# Uncomment this line to make Aegisub look for a keyframes file for the video, or ask to detect keyframes on scene changes if no file was found.\n# You can also change the GenKeyframesMode. Valid values are NEVER, ALWAYS, and ASK.\n#__aegi_keyframes = a.get_keyframes(filename, clip, __aegi_keyframes, generate=a.GenKeyframesMode.ASK)\n\n# Check if the file has an audio track. This requires the `bs` plugin.\n__aegi_hasaudio = 1 if a.check_audio(filename) else 0"
- 			}
- 		}
- 	},
--- 
-2.43.0
-
diff --git a/pkgs/applications/video/aegisub/0002-remove-git-version.patch b/pkgs/applications/video/aegisub/0002-remove-git-version.patch
index 503e38954bea..66bdc531ac7f 100644
--- a/pkgs/applications/video/aegisub/0002-remove-git-version.patch
+++ b/pkgs/applications/video/aegisub/0002-remove-git-version.patch
@@ -1,17 +1,55 @@
 diff --git a/tools/version.sh b/tools/version.sh
-index 8df33e175..f4adc8b9e 100755
+index 8df33e175..1f36fb4a0 100755
 --- a/tools/version.sh
 +++ b/tools/version.sh
-@@ -9,11 +9,7 @@ if ! test -d "${srcdir}/.git"; then
-       set -- $line
-       export $2=$(echo $3 | sed 's/"//g')
-     done < "${version_h_path}"
+@@ -3,20 +3,15 @@ srcdir="$2"
+ 
+ # If no git repo try to read from the existing git_version.h, for building from tarballs
+ version_h_path="${builddir}/git_version.h"
+-if ! test -d "${srcdir}/.git"; then
+   if test -f "${version_h_path}"; then
+-    while read line; do
+-      set -- $line
+-      export $2=$(echo $3 | sed 's/"//g')
+-    done < "${version_h_path}"
 -    if test x$BUILD_GIT_VERSION_NUMBER != x -a x$BUILD_GIT_VERSION_STRING != x; then
 -      exit 0
 -    else
 -      echo "invalid git_version.h"
 -      exit 2
+-    fi
++  while read line; do
++    set -- $line
++    export $2=$(echo $3 | sed 's/"//g')
++  done < "${version_h_path}"
++  if test x$BUILD_GIT_VERSION_NUMBER != x -a x$BUILD_GIT_VERSION_STRING != x; then
 +    exit 0
-     fi
    else
-     echo "git repo not found and no cached git_version.h"
+-    echo "git repo not found and no cached git_version.h"
++    echo "invalid git_version.h"
+     exit 2
+   fi
+ fi
+@@ -25,8 +20,8 @@ osx_bundle_sed_path="${builddir}/osx-bundle.sed"
+ last_svn_revision=6962
+ last_svn_hash="16cd907fe7482cb54a7374cd28b8501f138116be"
+ 
+-git_revision=$(expr $last_svn_revision + $(git rev-list --count $last_svn_hash..HEAD))
+-git_version_str=$(git describe --exact-match 2> /dev/null)
++git_revision=$(expr $last_svn_revision + 2744)
++git_version_str=""
+ installer_version='0.0.0'
+ resource_version='0, 0, 0'
+ if test x$git_version_str != x; then
+@@ -37,9 +32,8 @@ if test x$git_version_str != x; then
+     resource_version=$(echo $git_version_str | sed 's/\./, /g')
+   fi
+ else
+-  git_branch="$(git symbolic-ref HEAD 2> /dev/null)" || git_branch="(unnamed branch)"
+-  git_branch="${git_branch##refs/heads/}"
+-  git_hash=$(git rev-parse --short HEAD)
++  git_branch="feature_11"
++  git_hash="20caaabc0"
+ 
+   git_version_str="${git_revision}-${git_branch}-${git_hash}"
+   tagged_release=0
\ No newline at end of file
