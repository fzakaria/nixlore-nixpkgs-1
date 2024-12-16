From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos-rebuild-ng: add Final annotations for some constants
Date: Mon, 16 Dec 2024 12:55:35 +0000
Message-ID: <365592.patch.ed7136fee403@nixpkgs.nixlore.dev>
In-Reply-To: <365592@nixpkgs.nixlore.dev>
References: <365592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365592/commits/ed7136fee403ffb559bb57e2b2df9301d0e99bf3
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py | 4 ++--
 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index f7c83f714937..54c8b71036e9 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -5,13 +5,13 @@ import shlex
 import subprocess
 from dataclasses import dataclass
 from getpass import getpass
-from typing import Self, Sequence, TypedDict, Unpack
+from typing import Final, Self, Sequence, TypedDict, Unpack
 
 from . import tmpdir
 
 logger = logging.getLogger(__name__)
 
-SSH_DEFAULT_OPTS = [
+SSH_DEFAULT_OPTS: Final = [
     "-o",
     "ControlMaster=auto",
     "-o",
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
index ca71a6ddd8c3..521af84ce464 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/tmpdir.py
@@ -1,5 +1,6 @@
 from pathlib import Path
 from tempfile import TemporaryDirectory
+from typing import Final
 
-TMPDIR = TemporaryDirectory(prefix="nixos-rebuild.")
-TMPDIR_PATH = Path(TMPDIR.name)
+TMPDIR: Final = TemporaryDirectory(prefix="nixos-rebuild.")
+TMPDIR_PATH: Final = Path(TMPDIR.name)
