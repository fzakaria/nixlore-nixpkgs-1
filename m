From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t-rex: add geospatial team to maintainers
Date: Tue, 28 Nov 2023 19:05:40 +0000
Message-ID: <270617.rc1408263850@nixpkgs.nixlore.dev>
In-Reply-To: <270617.rc1408219094@nixpkgs.nixlore.dev>
References: <270617@nixpkgs.nixlore.dev> <270617.rc1408219094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270617#discussion_r1408263850
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/t-rex/default.nix b/pkgs/servers/geospatial/t-rex/default.nix
> @@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://t-rex.tileserver.ch/";
>      changelog = "https://github.com/t-rex-tileserver/t-rex/blob/v${version}/CHANGELOG.md";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ sikmir ];
> +    maintainers = teams.geospatial.members;
>      mainProgram = "t_rex";
>      platforms = platforms.unix;
>      broken = true;  # https://github.com/t-rex-tileserver/t-rex/issues/302

This works for me:
```patch
diff --git i/pkgs/servers/geospatial/t-rex/default.nix w/pkgs/servers/geospatial/t-rex/default.nix
index c96d8a8247f5..b06d4061ffd0 100644
--- i/pkgs/servers/geospatial/t-rex/default.nix
+++ w/pkgs/servers/geospatial/t-rex/default.nix
@@ -2,16 +2,16 @@

 rustPlatform.buildRustPackage rec {
   pname = "t-rex";
-  version = "0.14.3";
+  version = "0.15.0-alpha3";

   src = fetchFromGitHub {
     owner = "t-rex-tileserver";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-LUVk5li2cl/LKbhKOh6Bbwav0GEuI/vUbDPLn7NSRIs=";
+    hash = "sha256-oZZrR86/acoyMX3vC1JGrpc8G+DEuplqfEAnaP+TBGU=";
   };

-  cargoHash = "sha256-I4QmjTTKUp9iugEwzM0xCcNLvF5ozeBdYmbi8sytY88=";
+  cargoHash = "sha256-nxq4mX2Sy6Hyi8tA2CQsQwISB/kau4DEkAgIm4SvGns=";

   nativeBuildInputs = [ pkg-config ];

@@ -25,6 +25,5 @@ rustPlatform.buildRustPackage rec {
     maintainers = teams.geospatial.members;
     mainProgram = "t_rex";
     platforms = platforms.unix;
-    broken = true;  # https://github.com/t-rex-tileserver/t-rex/issues/302
   };
 }
```
