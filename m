From: "mawz" <mawz@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffsubsync: fix Fixes issue where ffs could not be run.
Date: Mon, 02 Sep 2024 07:43:46 +0000
Message-ID: <338957.patch.be50cd8e6ca4@nixpkgs.nixlore.dev>
In-Reply-To: <338957@nixpkgs.nixlore.dev>
References: <338957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338957/commits/be50cd8e6ca4d07d81c0a624aaef8fc5ab8dcfff
X-GitHub-Login: bercribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffsubsync/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ff/ffsubsync/package.nix b/pkgs/by-name/ff/ffsubsync/package.nix
index f247edf6e2aa..35885e0f725b 100644
--- a/pkgs/by-name/ff/ffsubsync/package.nix
+++ b/pkgs/by-name/ff/ffsubsync/package.nix
@@ -34,9 +34,11 @@ python3.pkgs.buildPythonApplication rec {
     ffmpeg-python
     future
     numpy
+    pkgs.ffmpeg
     pysubs2
     chardet
     rich
+    setuptools
     six
     srt
     tqdm
