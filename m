From: "dmitmel" <dmitmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sjq: init at 0.4.1
Date: Fri, 27 Nov 2026 15:29:07 +0000
Message-ID: <594025.c7222113895@nixpkgs.nixlore.dev>
In-Reply-To: <594025@nixpkgs.nixlore.dev>
References: <594025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594025#issuecomment-7222113895
X-GitHub-Login: dmitmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127152907.NRj0cLqIxRZbywHPKF1s9dLyBgyTD0mdp9tG6C-B8U8@z>

Do you mind also enabling the check phase?
```diff
diff --git a/pkgs/by-name/sj/sjq/package.nix b/pkgs/by-name/sj/sjq/package.nix
index 857a8219c21c..402796baf898 100644
--- a/pkgs/by-name/sj/sjq/package.nix
+++ b/pkgs/by-name/sj/sjq/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   simdjson,
+  python3,
   versionCheckHook,
   nix-update-script,
 }:
@@ -33,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SJQ_SYSTEM_SIMDJSON" true)
   ];
 
+  nativeCheckInputs = [ python3 ];
+  doCheck = true;
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
```
It is also possible to add `jq` to `nativeCheckInputs` to run the compatibility tests against real jq, but I'm not sure if this is appropriate in our case (sure, the upstream developers do testing against real jq, but that is their concern, if jq suddenly updates independent of this package, this package will break). Regardless, they do have the reference output they are expecting from jq (at v1.8.2 currently) in the so-called "golden tests" checked into the repo ([example](https://github.com/simdjson/sjq/blob/v0.4.0/tests/cases/builtins.test)), which are run by the Python harness by default, running which I think is useful and appropriate for us as packagers.
