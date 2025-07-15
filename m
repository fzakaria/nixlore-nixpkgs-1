From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-agent: 0.3.2 -> 0.3.2-unstable-2024-11-16
Date: Tue, 15 Jul 2025 19:46:31 +0000
Message-ID: <423149.c3075285143@nixpkgs.nixlore.dev>
In-Reply-To: <423149@nixpkgs.nixlore.dev>
References: <423149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423149#issuecomment-3075285143
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Review
- Use a commit SHA for `rev` instead of `"main"` to avoid source invalidation when the branch is updated.
- Enable tests (though there are no tests for figma-agent itself, there are bindgen tests) but skip failing suite.
- Reorder meta attributes, update description, add required platforms field.
``` diff
diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
index bce388415a67..065558ad4cbb 100644
--- a/pkgs/by-name/fi/figma-agent/package.nix
+++ b/pkgs/by-name/fi/figma-agent/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage {
   src = fetchFromGitHub {
     owner = "neetly";
     repo = "figma-agent-linux";
-    rev = "main";
+    rev = "6709a1b7ffcbfb227472d8f017bfbbda77ddca7d";
     sha256 = "sha256-Cq+ivyrj6wt7DEUM730BG44sMkpOMt4qxb+J3itVar4=";
   };

@@ -30,14 +30,17 @@ rustPlatform.buildRustPackage {
     freetype
   ];

-  # No tests on `figma-agent-linux`.
-  doCheck = false;
+  checkFlags = [
+    # All tests fail due to unavailable bindings
+    "--skip=figma-agent-freetype-sys"
+  ];

   meta = {
+    description = "Figma Agent for Linux with a focus on performance";
     homepage = "https://github.com/neetly/figma-agent-linux";
-    description = "Figma Agent for Linux (a.k.a. Font Helper)";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ ercao ];
     mainProgram = "figma-agent";
+    platforms = lib.platforms.linux;
   };
 }

```
Ercao can be removed from the meta maintainers list, they have not been active for at least 2 years.
``` shellsession
$ git log --author="ercao <vip@ercao.cn>"
commit a3fecefff9aa2f6da75861f2f7aabe52692d7389
Author: ercao <vip@ercao.cn>
Date:   Sun Apr 9 20:47:43 2023 +0800

    figma-agent: init at 0.2.7

    Signed-off-by: ercao <vip@ercao.cn>

commit 6ea6e3ca291627f0df808f397000422c964ca58c
Author: ercao <vip@ercao.cn>
Date:   Thu Dec 8 10:56:59 2022 +0800

    fcitx5-with-addons: make fcitx5-lua addon optional

    Signed-off-by: ercao <vip@ercao.cn>

commit 6a2a15948b3c5c8461be348ccc59b939f281ef0c
Author: ercao <vip@ercao.cn>
Date:   Thu Dec 8 10:55:40 2022 +0800

    fcitx5-with-addons: fix not found liblua.so

    Signed-off-by: ercao <vip@ercao.cn>

commit a25c3c56e74ff7827c9326534368bac247106ea0
Author: ercao <vip@ercao.cn>
Date:   Sun Nov 6 14:59:10 2022 +0800

    figma-linux: init at 0.10.1

    Signed-off-by: ercao <vip@ercao.cn>

commit 90babdcf38cd283b116fed0d79bf815e270c4638
Author: ercao <vip@ercao.cn>
Date:   Sun Nov 6 14:48:22 2022 +0800

    maintainers: add ercao

    Signed-off-by: ercao <vip@ercao.cn>
```
