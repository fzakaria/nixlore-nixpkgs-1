From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fetch-nupkg SkiaSharp.NativeAssets.Linux 3.0.0-preview.4.1
Date: Tue, 22 Sep 2026 14:25:54 +0000
Message-ID: <370827.c5778288888@nixpkgs.nixlore.dev>
In-Reply-To: <370827@nixpkgs.nixlore.dev>
References: <370827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370827#issuecomment-5778288888
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 3f02ee5c603e..950d1bbefa58 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -79,7 +79,10 @@
       lib.optionalAttrs stdenv.hostPlatform.isLinux {
         nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ autoPatchelfHook ];
 
-        buildInputs = old.buildInputs or [ ] ++ [ fontconfig ];
+        buildInputs = old.buildInputs or [ ] ++ [
+          fontconfig
+          (lib.getLib stdenv.cc.cc)
+        ];
 
         preInstall = old.preInstall or "" + ''
           cd runtimes
```

This should fix it.  I might make it conditional on version once I track down where it changed (3+ I'm guessing).  Is anyone able to test this?
