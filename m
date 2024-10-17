From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Thu, 17 Oct 2024 18:29:08 +0000
Message-ID: <301666.c2420250224@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2420250224
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @corngood could you help with this? I'm not exactly sure how these AppHost things work...

I think you just need:

```
diff --git a/pkgs/by-name/me/mesen/package.nix b/pkgs/by-name/me/mesen/package.nix
index a5fd5a47f1a2..bc8d722799c3 100644
--- a/pkgs/by-name/me/mesen/package.nix
+++ b/pkgs/by-name/me/mesen/package.nix
@@ -37,6 +37,10 @@ buildDotnetModule rec {
 
   projectFile = [ "UI/UI.csproj" ];
 
+  dotnetFlags = [
+    "-p:RuntimeIdentifier=${dotnetCorePackages.systemToDotnetRid clangStdenv.hostPlatform.system}"
+  ];
+
   executables = [ "Mesen" ];
 
   nugetDeps = ./deps.nix;
```

To stop it from overriding the RID to windows.  That's a property they set in their makefile.  You should then re-run `fetch-deps`, which should remove `Microsoft.NETCore.App.Host.win-x64` from the lock file.
