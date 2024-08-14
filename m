From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Wed, 14 Aug 2024 13:29:50 +0000
Message-ID: <334216.c2288751863@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2288751863
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a good call. I did manage to make this work by patching the `pcsclite` package to manually fiddle the pkgconfig file, but that doesn't feel like a better route...

```diff
diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index eedec6b239fd..82f79202181d 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -85,6 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput bin/pcsc-spy "$dev"
   '';
 
+  postFixup = ''
+    sed -i "/^includedir=/s|=''${dev}/include|=''${dev}/include/PCSC|" $dev/lib/pkgconfig/libpcsclite.pc
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
```
