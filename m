From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Allow for building games with other dotnet versions
Date: Mon, 07 Jul 2025 18:34:05 +0000
Message-ID: <423252.c3046167508@nixpkgs.nixlore.dev>
In-Reply-To: <423252@nixpkgs.nixlore.dev>
References: <423252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423252#issuecomment-3046167508
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the past I overrided the dotnet input to 9 and everything worked.

Are you talking about in godot itself, or a downstream package?

I'm not exactly sure when this stopped working, but I think what's needed is something like:

```
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 40a4682bfd00..ac017b4cd861 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -297,8 +297,8 @@ let
               mv "$out"/libexec/GodotSharp/Tools/nupkgs "$out"/share/nuget/source
 
               wrapProgram $out/libexec/${binary} \
-                --set DOTNET_ROOT ${dotnet-sdk}/share/dotnet \
-                --prefix PATH : "${
+                --set-default DOTNET_ROOT ${dotnet-sdk}/share/dotnet \
+                --suffix PATH : "${
                   lib.makeBinPath [
                     dotnet-sdk
                   ]
```

If I do this, and:
- set `DOTNET_ROOT` to `DOTNET_ROOT=${dotnet-sdk_9}/share/dotnet`,
- add `dotnet-sdk_9` to PATH

I can build a godot project that uses net9, and it doesn't require rebuilding godot, but it doesn't run in an export template, presumably because that is statically linked against the net8 runtime.

How do you handle exports?

Edit: actually I was mistaken.  It's not statically linked, and it's not building correctly in my test, so I'll need to do a bit more investigation.
