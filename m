From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 09:15:11 +0000
Message-ID: <318047.rc1632910389@nixpkgs.nixlore.dev>
In-Reply-To: <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1632910389
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/default.nix b/pkgs/games/julius/default.nix
> @@ -18,16 +25,37 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  buildInputs = [
> +    SDL2
> +    SDL2_mixer
> +    libpng
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk_11_0.frameworks.Cocoa

```suggestion
    darwin.apple_sdk.frameworks.Cocoa
```

I believe that selecting the framework is done with overrideSDK with something like:

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bab9b00055c..14f35970f846 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36248,7 +36248,11 @@ with pkgs;
 
   heroic = callPackage ../games/heroic/fhsenv.nix { };
 
-  julius = callPackage ../games/julius { };
+  julius = callPackage ../games/julius {
+    stdenv = if stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "11"
+      then overrideSDK stdenv "11.0"
+      else stdenv;
+  };
 
   jumpnbump = callPackage ../games/jumpnbump { };
 
```

or similar. see `all-packages.nix` for more examples.
