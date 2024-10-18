From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Fri, 18 Oct 2024 08:01:34 +0000
Message-ID: <345954.rc1806060606@nixpkgs.nixlore.dev>
In-Reply-To: <345954.rc1789304250@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev> <345954.rc1789304250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1806060606
X-GitHub-Login: GaetanLepage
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

> It can be moved into `package.nix` by optionally injecting systemd into `buildInputs`.

Currently, I add it systematically to `buildInputs` (as soon as the hostPlatform is linux).
Do you want me to introduce back a conditional on `systemd.meta.broken` ?

Like so for instance:
```
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      systemd
-      voms
-    ];
+    ++ lib.optionals stdenv.hostPlatform.isLinux (
+      [
+        voms
+      ]
+      ++ lib.optional (!systemd.meta.broken) systemd
+    );
```
