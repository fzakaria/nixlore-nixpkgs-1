From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: fix broken aarch64 build due to missing plugin test
Date: Wed, 27 Dec 2023 04:00:56 +0000
Message-ID: <277032.patch.6fcd9c7e933d@nixpkgs.nixlore.dev>
In-Reply-To: <277032@nixpkgs.nixlore.dev>
References: <277032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277032/commits/6fcd9c7e933d12f0295653174dd64aeb2ed5b60d
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `absubmit` plugin for beets has no respective plugin test that
is named after the default plugin test schema defined in `common.nix` [1],
so not explicitly declaring that the plugin has *no tests* (i.e. the
respective test list is empty), `mkPlugin` will try to disable the
non-existant test `test/test_absubmit.py`), breaking beet's build.

[1]: https://github.com/NixOS/nixpkgs/blob/c7916a507b6657f82a42741790a86e66f7783480/pkgs/tools/audio/beets/common.nix#L39
---
 pkgs/tools/audio/beets/builtin-plugins.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
index e3bc10210441..ae6b7e17b26d 100644
--- a/pkgs/tools/audio/beets/builtin-plugins.nix
+++ b/pkgs/tools/audio/beets/builtin-plugins.nix
@@ -14,6 +14,7 @@
   absubmit = {
     enable = lib.elem stdenv.hostPlatform.system essentia-extractor.meta.platforms;
     wrapperBins = [ essentia-extractor ];
+    testPaths = [ ];
   };
   acousticbrainz.propagatedBuildInputs = [ python3Packages.requests ];
   albumtypes = { };
