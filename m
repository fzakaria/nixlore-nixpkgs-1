From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] ffmpeg: fix segfault using libx265
Date: Wed, 19 Feb 2025 02:04:29 +0000
Message-ID: <383233.patch.04c0505b2a94@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233/commits/04c0505b2a941206bc285e4ed99dfce6004f816d
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ffmpeg/fix-fate-ffmpeg-spec-disposition-7.1.patch  | 10 ----------
 1 file changed, 10 deletions(-)
 delete mode 100644 pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-spec-disposition-7.1.patch

diff --git a/pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-spec-disposition-7.1.patch b/pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-spec-disposition-7.1.patch
deleted file mode 100644
index 998c4d97f617..000000000000
--- a/pkgs/development/libraries/ffmpeg/fix-fate-ffmpeg-spec-disposition-7.1.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/tests/fate/ffmpeg.mak b/tests/fate/ffmpeg.mak
-index 869376dd18..d9348ee837 100644
---- a/tests/fate/ffmpeg.mak
-+++ b/tests/fate/ffmpeg.mak
-@@ -266,4 +266,4 @@
- 
- # test matching by stream disposition
- fate-ffmpeg-spec-disposition: CMD = framecrc -i $(TARGET_SAMPLES)/mpegts/pmtchange.ts -map '0:disp:visual_impaired+descriptions:1' -c copy
--FATE_FFMPEG-$(call FRAMECRC, MPEGTS,,) += fate-ffmpeg-spec-disposition
-+FATE_SAMPLES_FFMPEG-$(call FRAMECRC, MPEGTS,,) += fate-ffmpeg-spec-disposition
