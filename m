From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.3 -> 3.8.0
Date: Mon, 20 Nov 2023 19:27:14 +0000
Message-ID: <267990.r1740552636@nixpkgs.nixlore.dev>
In-Reply-To: <267990@nixpkgs.nixlore.dev>
References: <267990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267990#pullrequestreview-1740552636
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @l0b0 , `pytest-benchmark` needs to be added to `nativeInstallCheckInputs`:

```
diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 43a80425c4fd..9a7a041d0397 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -212,6 +212,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
   nativeInstallCheckInputs = with python3.pkgs; [
     pytestCheckHook
+    pytest-benchmark
     pytest-env
     filelock
     lxml
```

but some tiledb tests still fail.
