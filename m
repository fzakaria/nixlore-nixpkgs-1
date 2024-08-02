From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Fri, 02 Aug 2024 15:11:48 +0000
Message-ID: <303010.c2265618005@nixpkgs.nixlore.dev>
In-Reply-To: <303010@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#issuecomment-2265618005
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings  @afh The default Apple SDK on `x86_64-darwin` is older than that of `aarch64-darwin`, so it only fails there.

The fix is simple:

```diff
diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index fb38abf7d7a7..9bf9ad54f5cd 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -41,7 +41,7 @@ buildGoModule rec {
       libXxf86vm
     ]
     ++ (lib.optionals stdenv.isDarwin (
-      with darwin.apple_sdk.frameworks;
+      with darwin.apple_sdk_11_0.frameworks;
       [
         Carbon
         Cocoa
```

With this fix, it at least starts building. Going to report on the full build when it's done.
