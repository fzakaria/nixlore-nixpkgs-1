From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rio: v0.0.28 -> v0.0.29
Date: Thu, 07 Dec 2023 13:22:26 +0000
Message-ID: <272322.c1845335964@nixpkgs.nixlore.dev>
In-Reply-To: <272322@nixpkgs.nixlore.dev>
References: <272322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272322#issuecomment-1845335964
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TornaxO7 see if this helps?

```diff
modified   pkgs/applications/terminal-emulators/Rio/default.nix
@@ -31,6 +31,7 @@ let
   rlinkLibs = if stdenv.isDarwin then [
     darwin.libobjc
     darwin.apple_sdk_11_0.frameworks.AppKit
+    darwin.apple_sdk_11_0.frameworks.VisionKit
   ] else [
     (lib.getLib gcc-unwrapped)
     fontconfig
```
