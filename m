From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/41] nixos-rebuild-ng: add logging for captured output values
Date: Fri, 29 Nov 2024 20:14:23 +0000
Message-ID: <360215.patch.d704aae2cff6@nixpkgs.nixlore.dev>
In-Reply-To: <360215@nixpkgs.nixlore.dev>
References: <360215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360215/commits/d704aae2cff68bb6dd409c7467dca78f956d713a
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-rebuild-ng/src/nixos_rebuild/process.py     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 1232275d23c3..946cc70f6a69 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -118,14 +118,14 @@ def run_wrapper(
             args = ["sudo", *args]
 
     logger.debug(
-        "calling run with args=%s, kwargs=%s, extra_env=%s",
+        "calling run with args=%r, kwargs=%r, extra_env=%r",
         args,
         kwargs,
         extra_env,
     )
 
     try:
-        return subprocess.run(
+        r = subprocess.run(
             args,
             check=check,
             env=env,
@@ -136,6 +136,11 @@ def run_wrapper(
             errors="surrogateescape",
             **kwargs,
         )
+
+        if kwargs.get("capture_output") or kwargs.get("stderr") or kwargs.get("stdout"):
+            logger.debug("captured output stdout=%r, stderr=%r", r.stdout, r.stderr)
+
+        return r
     except subprocess.CalledProcessError:
         if sudo and remote:
             logger.error(
