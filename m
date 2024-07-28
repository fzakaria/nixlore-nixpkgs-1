From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: auto update version, build date & hash
Date: Sun, 28 Jul 2024 11:24:45 +0000
Message-ID: <330619.c2254482295@nixpkgs.nixlore.dev>
In-Reply-To: <330619@nixpkgs.nixlore.dev>
References: <330619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330619#issuecomment-2254482295
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use the previous release (0.2.4) to test this:

```nix
rustPlatform.buildRustPackage rec {
  pname = "yazi";
  version = "0.2.4";

  src = fetchFromGitHub {
    owner = "sxyazi";
    repo = "yazi";
    rev = "v${version}";
    hash = "sha256-c8fWWCOVBqQVdQch9BniCaJPrVEOCv35lLH8/hMIbvE=";
  };

  cargoHash = "sha256-VeDyO+KCD3Axse4iPIoRxIvoAn3L33e2ObBZFV/REeg=";
  env.VERGEN_BUILD_DATE = "2024-03-09";
```

Update with:
```
nix-shell maintainers/scripts/update.nix --argstr package yazi-unwrapped
```
Result:
```
Going to be running update for following packages:
 - yazi-0.2.4

Press Enter key to continue...

Running update for:
 - yazi-0.2.4: UPDATING ...
 - yazi-0.2.4: DONE.

Packages updated!
```
```diff
 rustPlatform.buildRustPackage rec {
   pname = "yazi";
-  version = "0.2.4";
+  version = "0.2.5";
 
   src = fetchFromGitHub {
     owner = "sxyazi";
     repo = "yazi";
     rev = "v${version}";
-    hash = "sha256-c8fWWCOVBqQVdQch9BniCaJPrVEOCv35lLH8/hMIbvE=";
+    hash = "sha256-RwkgJX4naD3t97ce4Zg/VWJ41QiVFFqDW5nHpyMtISY=";
   };
 
-  cargoHash = "sha256-VeDyO+KCD3Axse4iPIoRxIvoAn3L33e2ObBZFV/REeg=";
+  cargoHash = "sha256-qnbinuTuaPiD7ib3aCJzSwuA4s3naFzi+txqX7jkHIo=";
 
   env.YAZI_GEN_COMPLETIONS = true;
   env.VERGEN_GIT_SHA = "Nixpkgs";
-  env.VERGEN_BUILD_DATE = "2024-03-09";
+  env.VERGEN_BUILD_DATE = "2024-04-23";
```

If the package is already up to date, the script will just exit.
