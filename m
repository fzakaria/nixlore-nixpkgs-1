From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-pi: add qtwayland dep
Date: Mon, 07 Jul 2025 06:33:01 +0000
Message-ID: <423115.patch.95c0d7765209@nixpkgs.nixlore.dev>
In-Reply-To: <423115@nixpkgs.nixlore.dev>
References: <423115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423115/commits/95c0d7765209f22de2e10a07f5d202601ec85c25
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running sonic-pi under wayland/sway, I noticed the following output:

```
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
```

I couldn't find any functional issue due to this, but looked into it
anyway.

Adding `qtwayland` dependency resolves this issue, it now prints:

```
qt.qpa.wayland: Wayland does not support QWindow::requestActivate()

```

The dependency on `qtwayland` is documented upstream in
https://github.com/sonic-pi-net/sonic-pi/blob/5145973b25a7f21cf94151f5978ba4819550012d/BUILD-LINUX.md?plain=1#L63

Which looks a bit healthier. Not sure if there are other things to
improve for wayland support, but this is a start.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/applications/audio/sonic-pi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index 221f67badc02..124f3a264389 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -11,6 +11,7 @@
   qtbase,
   qtsvg,
   qttools,
+  qtwayland,
   qwt,
   qscintilla,
   kissfftFloat,
@@ -82,6 +83,7 @@ stdenv.mkDerivation rec {
       qtbase
       qtsvg
       qttools
+      qtwayland
       qwt
       qscintilla
       kissfftFloat
