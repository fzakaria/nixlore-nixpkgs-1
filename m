From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "SSL certificate problem: unable to get local issuer certificate" on several packages
Date: Tue, 08 Jul 2025 14:47:01 +0000
Message-ID: <409848.c3049260459@nixpkgs.nixlore.dev>
In-Reply-To: <409848@nixpkgs.nixlore.dev>
References: <409848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409848#issuecomment-3049260459
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's check something: what is you `NIX_SSL_CERT_PATH` in a FOD?

Please, cd into a local checkout of nixpkgs.
(If you don't have one already, run `git clone https://github.com/NixOS/nixpkgs --depth=1` to clone the repo)

Then, apply the following changes to it:
```patch
diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index 374d55b0456c..d887e5c84916 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -112,7 +112,6 @@ lib.makeOverridable (
         nativeBuildInputs =
           [
             git
-            cacert
           ]
           ++ lib.optionals fetchLFS [ git-lfs ]
           ++ nativeBuildInputs;
diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
index 9d55c9019e08..2af8e15f31c9 100755
--- a/pkgs/build-support/fetchgit/nix-prefetch-git
+++ b/pkgs/build-support/fetchgit/nix-prefetch-git
@@ -2,6 +2,9 @@

 set -e -o pipefail

+echo "NIX_SSL_CERT_FILE: $NIX_SSL_CERT_FILE"
+exit 1
+
 url=
 rev=
 expHash=
```

Now, run `nix-build -A guix.src --check`
(`guix.src` uses `fetchgit`)

If you see `NIX_SSL_CERT_FILE: /no-cert-file.crt`, it means that the impure env var is not being inherited from the nix-daemon somehow.
