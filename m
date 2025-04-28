From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] signal-desktop: cleanup `copy-noto-emoji.py`
Date: Mon, 28 Apr 2025 14:52:45 +0000
Message-ID: <402557.patch.3ce392cd6665@nixpkgs.nixlore.dev>
In-Reply-To: <402557@nixpkgs.nixlore.dev>
References: <402557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402557/commits/3ce392cd6665cd22a0b2f9b70759d80d72f7b831
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0599ee40a977197e029c4f8ed9d88974aaabd676)
---
 .../si/signal-desktop/copy-noto-emoji.py      | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/copy-noto-emoji.py b/pkgs/by-name/si/signal-desktop/copy-noto-emoji.py
index 393519e5c1f0..8acaebcb23d7 100644
--- a/pkgs/by-name/si/signal-desktop/copy-noto-emoji.py
+++ b/pkgs/by-name/si/signal-desktop/copy-noto-emoji.py
@@ -55,21 +55,6 @@ def emoji_to_noto_name(emoji: str) -> str:
     )
 
 
-def emoji_to_emoji_data_name(emoji: str) -> str:
-    r"""Return the npm emoji-data emoji name of an emoji.
-
-    emoji-data emoji names are hyphen‐minus‐separated Unicode scalar
-    values, represented in lowercase big‐endian hex padded to at least
-    four digits.
-
-    >>> emoji_to_emoji_data_name("😶‍🌫️")
-    '1f636-200d-1f32b-fe0f'
-    >>> emoji_to_emoji_data_name("\U0001f636\u200d\U0001f32b\ufe0f")
-    '1f636-200d-1f32b-fe0f'
-    """
-    return "-".join(f"{ord(scalar_value):04x}" for scalar_value in emoji)
-
-
 def _main() -> None:
     noto_png_path, asar_root = (Path(arg) for arg in sys.argv[1:])
     asar_root = asar_root.absolute()
@@ -77,16 +62,6 @@ def _main() -> None:
     out_path = asar_root / "images" / "nixpkgs-emoji"
     out_path.mkdir(parents=True)
 
-    emoji_data_out_path = (
-        asar_root
-        / "node_modules"
-        / "emoji-datasource-apple"
-        / "img"
-        / "apple"
-        / "64"
-    )
-    emoji_data_out_path.mkdir(parents=True)
-
     jumbomoji_json_path = asar_root / "build" / "jumbomoji.json"
     with jumbomoji_json_path.open() as jumbomoji_json_file:
         jumbomoji_packs = json.load(jumbomoji_json_file)
@@ -107,10 +82,6 @@ def _main() -> None:
                 )
                 continue
 
-            (
-                emoji_data_out_path / f"{emoji_to_emoji_data_name(emoji)}.png"
-            ).symlink_to(out_path / emoji)
-
     print(out_path.relative_to(asar_root))
 
 
