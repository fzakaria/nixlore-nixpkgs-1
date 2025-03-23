From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 03:47:51 +0000
Message-ID: <392060.rc2009003847@nixpkgs.nixlore.dev>
In-Reply-To: <392060.rc2008989075@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.rc2008989075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2009003847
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

With the following diff applied/stashed on a Rock 5B (A76/A55 cores)

```patch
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
```

using `with lib`

```
# hyperfine --min-runs 100 --warmup 3 -- 'nix-instantiate --eval --expr "with import ./. {}; python3.pkgs.aiosonos.meta.homepage"'
Benchmark 1: nix-instantiate --eval --expr "with import ./. {}; python3.pkgs.aiosonos.meta.homepage"
  Time (mean ± σ):     349.4 ms ±  16.3 ms    [User: 254.3 ms, System: 90.3 ms]
  Range (min … max):   330.1 ms … 389.8 ms    100 runs
```
 

and without `with lib`

```
# hyperfine --min-runs 100 --warmup 3 -- 'nix-instantiate --eval --expr "with import ./. {}; python3.pkgs.aiosonos.meta.homepage"'
Benchmark 1: nix-instantiate --eval --expr "with import ./. {}; python3.pkgs.aiosonos.meta.homepage"
  Time (mean ± σ):     353.7 ms ±  18.9 ms    [User: 254.4 ms, System: 94.3 ms]
  Range (min … max):   327.2 ms … 390.4 ms    100 runs
```

That doesn't look like a significant difference that is really measurable to me. Though I will agree that bringing less stuff into the context could spare some cycles.

However, all I'm asking for is to make this a lint, and not a nit-picking session. You started by making a claim that it would be faster and that seemed like a bit of a wild argument to make.
