From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: store pinned metadata.json as plain text
Date: Wed, 09 Dec 2026 16:23:24 +0000
Message-ID: <599905.patch.e0c6c2d98282@nixpkgs.nixlore.dev>
In-Reply-To: <599905@nixpkgs.nixlore.dev>
References: <599905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599905/commits/e0c6c2d98282553320eed797b6083c8f8cc0543b
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, extensions.json stored the metadata.json contents
base64-encoded. Base64 hides the redundancy between entries from the
compressor, which bloats the nixpkgs tarball.

Instead, store the metadata.json content as a plain JSON string and
write it out using `printf` and `escapeShellArg`.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../gnome/extensions/buildGnomeExtension.nix  |    4 +-
 .../desktops/gnome/extensions/extensions.json | 6740 ++++++++---------
 .../gnome/extensions/update-extensions.py     |   41 +-
 3 files changed, 3390 insertions(+), 3395 deletions(-)

[nixlore: this patch is 6501030 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/e0c6c2d98282553320eed797b6083c8f8cc0543b.patch
