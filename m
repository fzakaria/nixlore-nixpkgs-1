From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Fri, 18 Oct 2024 13:42:49 +0000
Message-ID: <345954.rc1806514508@nixpkgs.nixlore.dev>
In-Reply-To: <345954.rc1789304250@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.rc1789304250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1806514508
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2032,7 +2032,7 @@ with pkgs;
>  
>    xpaste = callPackage ../tools/text/xpaste { };
>  
> -  xrootd = callPackage ../tools/networking/xrootd {
> +  xrootd = callPackage ../by-name/xr/xrootd/package.nix {
>      # Workaround systemd static build breakage
>      systemd = if systemd.meta.broken then null else systemd;

The `systemd` package now vetoes static host platforms using `badPlatform` instead of `broken`.

The following works

```patch
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      systemd
-      voms
-    ];
+    ++ lib.filter (lib.meta.availableOn stdenv.hostPlatform) [
+      systemd # only available on specific non-static Linux platforms
+      voms # only available on Linux due to gsoap failing to build on Darwin
+    ];
```
