From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-23.11] rustPackages_1_76.{cargo,rustc}: init at 1.76.0
Date: Sat, 23 Mar 2024 01:09:56 +0000
Message-ID: <298206.c2016254702@nixpkgs.nixlore.dev>
In-Reply-To: <298206@nixpkgs.nixlore.dev>
References: <298206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298206#issuecomment-2016254702
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully ran `nixpkgs-review` (no rebuilds) and
```
nix-build -A rustPackages_1_76.rustc.tests
/nix/store/inzvn4d14gybk3226bk673844ga0033k-fd-8.7.1
/nix/store/i66qfwlmz1n30h90ncn5fwm2hkm6fsxr-firefox-124.0.1
/nix/store/jc774xyapmj56icn80q9h60nhavxc272-ripgrep-13.0.0
/nix/store/7x5my7mr0c2yv6iva50zr2fyxi8w63p3-thunderbird-115.8.1
/nix/store/af93ccrskfzd6azq09hl9xswjjcyclhb-wezterm-20230712-072601-f4abf8fd
```

for this PR on `x86_64-linux`.

I also successfully built one of the packages I maintain with `rustPackages_1_76.rustPlatform.buildRustPackage` using
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51039b08d6cd..02acb2066ebf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22398,7 +22398,9 @@ with pkgs;
   LASzip = callPackage ../development/libraries/LASzip { };
   LASzip2 = callPackage ../development/libraries/LASzip/LASzip2.nix { };
 
-  laurel = callPackage ../servers/monitoring/laurel/default.nix { };
+  laurel = callPackage ../servers/monitoring/laurel/default.nix {
+    inherit (rustPackages_1_76) rustPlatform;
+  };
 
   lcm = callPackage ../development/libraries/lcm { };
 
```
