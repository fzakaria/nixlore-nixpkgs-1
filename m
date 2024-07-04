From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 04 Jul 2024 16:52:39 +0000
Message-ID: <318525.rc1665916880@nixpkgs.nixlore.dev>
In-Reply-To: <318525.patch.a11caa6b2b52@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev> <318525.patch.a11caa6b2b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#discussion_r1665916880
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,19 +1,130 @@
> [...]
> +  libayatana-appindicator,
> +  mihomo,
> +  dbip-country-lite,
> +  v2ray-geoip,
> +  v2ray-domain-list-community,
>  }:
> +let
> +  mihomo-alpha = mihomo.overrideAttrs ({

```patch
diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 893b535772ac..662b44343902 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -22,7 +22,7 @@
   v2ray-domain-list-community,
 }:
 let
-  mihomo-alpha = mihomo.overrideAttrs ({
+  mihomo-alpha = mihomo.overrideAttrs {
     pname = "mihomo";
     version = "1.18.6-unstable-2024-06-28";

@@ -34,7 +34,7 @@ let
     };

     vendorHash = "sha256-lBHL4vD+0JDOlc6SWFsj0cerE/ypImoh8UFbL736SmA=";
-  });
+  };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clash-verge-rev";
```
