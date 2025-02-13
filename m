From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libiodbc
Date: Thu, 13 Feb 2025 13:34:05 +0000
Message-ID: <381423.c2656617892@nixpkgs.nixlore.dev>
In-Reply-To: <381423@nixpkgs.nixlore.dev>
References: <381423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381423#issuecomment-2656617892
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working patch:

```
diff --git a/pkgs/development/libraries/libiodbc/default.nix b/pkgs/development/libraries/libiodbc/default.nix
index fea90d439c24..fcf1cdec33b3 100644
--- a/pkgs/development/libraries/libiodbc/default.nix
+++ b/pkgs/development/libraries/libiodbc/default.nix
@@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-OJizLQeWE2D28s822zYDa3GaIw5HZGklioDzIkPoRfo=";
   };

+  configureFlags = [
+    "--disable-libodbc"
+  ];
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optionals useGTK [ gtk2 ] ++ lib.optional stdenv.hostPlatform.isDarwin Carbo
```

This patch will prevent following files from being created in `lib` directory:

```
-│   ├── libodbc.a -> libiodbc.a
-│   ├── libodbc.so -> libiodbc.so.2.1.31
```
