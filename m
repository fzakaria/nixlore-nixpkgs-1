From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Fri, 25 Apr 2025 23:32:43 +0000
Message-ID: <385366.c2831607639@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2831607639
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting...
@sybereal if it's OK, I would like to learn more about your setup. 

- Which Nix variant are you using?
  - Nix, Determinate Nix, Lix?
- What is your `ssl-cert-path` if you run `nix config show`
  - is it configured explicitly in `/etc/nix/nix.conf`?
- Is `$NIX_SSL_CERT_FILE` set in your normal shell environment
  - If yes, what is it set to?
- What is the `$NIX_SSL_CERT_FILE` set in FOD-based fetchers?
  - You can check it by applying this patch to your local checkout of nixpkgs,
and then running `nix-build -A mdbook.cargoDeps.vendorStaging --check`
```diff
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 5f5a16440778..c35ed125a3ea 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -70,6 +70,9 @@ let
           cd "$cargoRoot"
         fi

+        echo "cert file: $NIX_SSL_CERT_FILE"
+        exit 1
+
         fetch-cargo-vendor-util create-vendor-staging ./Cargo.lock "$out"

         runHook postBuild
 ```
