From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 03:23:13 +0000
Message-ID: <392060.rc2009000809@nixpkgs.nixlore.dev>
In-Reply-To: <392060.rc2008989075@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.rc2008989075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2009000809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "aiosonos"
> +    "aiosonos.api"
> +  ];
> +
> +  meta = with lib; {

Sorry, that was obviously for the derivation, not the meta attribute.

nix-instantiate -A python3.pkgs.aisonos
On an ARMv8 SBC with A76/A55 cores and the difference gets drowned out by the noise.

<pre>
# git pr 392060
remote: Enumerating objects: 281750, done.
remote: Counting objects: 100% (38251/38251), done.
remote: Total 281750 (delta 38251), reused 38251 (delta 38251), pack-reused 243499 (from 1)
Receiving objects: 100% (281750/281750), 162.67 MiB | 29.43 MiB/s, done.
Resolving deltas: 100% (190248/190248), completed with 11689 local objects.
From https://github.com/nixos/nixpkgs
 * [new ref]                   refs/pull/392060/head -> pr/392060
 * [new tag]                   24.11                 -> 24.11
Updating files: 100% (20049/20049), done.
Switched to branch 'pr/392060'

# hyperfine --warmup 3 -- "nix-instantiate -A python3.pkgs.aiosonos"
Benchmark 1: nix-instantiate -A python3.pkgs.aiosonos
  Time (mean ± σ):      3.051 s ±  0.044 s    [User: 1.766 s, System: 0.573 s]
  Range (min … max):    2.954 s …  3.097 s    10 runs

# git diff
diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index 9a82e3f11f1c..b774b61f4cb2 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -46,11 +46,11 @@ buildPythonPackage rec {
     "aiosonos.api"
   ];

-  meta = with lib; {
+  meta = {
     description = "Async python library to communicate with Sonos devices ";
     homepage = "https://github.com/music-assistant/aiosonos";
     changelog = "https://github.com/music-assistant/aiosonos/releases/tag/${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ autrimpo ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ autrimpo ];
   };
 }

# hyperfine --warmup 3 -- "nix-instantiate -A python3.pkgs.aiosonos"
Benchmark 1: nix-instantiate -A python3.pkgs.aiosonos
  Time (mean ± σ):      3.060 s ±  0.034 s    [User: 1.758 s, System: 0.591 s]
  Range (min … max):    3.020 s …  3.119 s    10 runs

# git diff
diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
index 9a82e3f11f1c..9003da121818 100644
--- a/pkgs/development/python-modules/aiosonos/default.nix
+++ b/pkgs/development/python-modules/aiosonos/default.nix
@@ -46,11 +46,11 @@ buildPythonPackage rec {
     "aiosonos.api"
   ];

-  meta = with lib; {
+  meta = {
     description = "Async python library to communicate with Sonos devices ";
     homepage = "https://github.com/music-assistant/aiosonos";
     changelog = "https://github.com/music-assistant/aiosonos/releases/tag/${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ autrimpo ];
+    license = [ lib.licenses.asl20 ];
+    maintainers = [ lib.maintainers.autrimpo ];
   };
 }

# hyperfine --warmup 3 -- "nix-instantiate -A python3.pkgs.aiosonos"
Benchmark 1: nix-instantiate -A python3.pkgs.aiosonos
  Time (mean ± σ):      3.040 s ±  0.024 s    [User: 1.765 s, System: 0.563 s]
  Range (min … max):    2.997 s …  3.083 s    10 runs
</pre>
