From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] nixos-rebuild-ng: add allow_tty parameter to process.run_wrapper
Date: Mon, 25 Nov 2024 20:09:54 +0000
Message-ID: <359097.patch.56203bca4e15@nixpkgs.nixlore.dev>
In-Reply-To: <359097@nixpkgs.nixlore.dev>
References: <359097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359097/commits/56203bca4e15c069d78af349a68b88bb71e978a6
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py  | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index dc738bd17285..1bdc7d95e36f 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -22,6 +22,7 @@ def run_wrapper(
     check: bool,  # make it explicit so we always know if the code is handling errors
     env: dict[str, str] | None = None,  # replaces the current environment
     extra_env: dict[str, str] | None = None,  # appends to the current environment
+    allow_tty: bool = True,
     remote: Ssh | None = None,
     sudo: bool = False,
     **kwargs: Unpack[RunKwargs],
@@ -34,7 +35,15 @@ def run_wrapper(
             args = ["env", *extra_env_args, *args]
         if sudo:
             args = ["sudo", *args]
-        if remote.tty:
+        if allow_tty:
+            # SSH's TTY will redirect all output to stdout, that may cause
+            # unwanted effects when used
+            assert not kwargs.get(
+                "capture_output"
+            ), "SSH's TTY is incompatible with capture_output"
+            assert not kwargs.get("stderr"), "SSH's TTY is incompatible with stderr"
+            assert not kwargs.get("stdout"), "SSH's TTY is incompatible with stdout"
+        if allow_tty and remote.tty:
             args = ["ssh", "-t", *remote.opts, remote.host, "--", *args]
         else:
             args = ["ssh", *remote.opts, remote.host, "--", *args]
