From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gnomeExtension: Reformat extension.json
Date: Wed, 18 Oct 2023 13:18:28 +0000
Message-ID: <261831.patch.a44cede2d721@nixpkgs.nixlore.dev>
In-Reply-To: <261831@nixpkgs.nixlore.dev>
References: <261831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261831/commits/a44cede2d721e1b746829411051b97f6975ae470
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea of having one line per extension for diff reasons mostly worked out well.
However, especially around major Gnome updates it happens that extensions only change
in the set of supported versions. This information is currently a bit hard to track,
since such a change would still result in a diff for the entire line, which can be pretty long.
Additionally, it may happen that this applies to many extensions at once, and the way git
renders diff (first all removals in a hunk, then all additions) makes it even harder
to track because now the change is not local in the diff.

Having one line per supported version per extension should solve this problem, while
still providing a good compromise in overall line count of the file.
It shall be noted that GitHub already refuses to render diffs on this file even for
comparatively small updates, therefore this change cannot really make it worse here.
---
 .../desktops/gnome/extensions/extensions.json | 7155 ++++++++++++++---
 .../gnome/extensions/update-extensions.py     |   36 +-
 2 files changed, 6143 insertions(+), 1048 deletions(-)

[nixlore: this patch is 7827038 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/a44cede2d721e1b746829411051b97f6975ae470.patch
