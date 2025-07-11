From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Allow for building games with other dotnet versions
Date: Fri, 11 Jul 2025 05:06:05 +0000
Message-ID: <423252.c3060554450@nixpkgs.nixlore.dev>
In-Reply-To: <423252@nixpkgs.nixlore.dev>
References: <423252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423252#issuecomment-3060554450
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested that and it seems to be working great. 👍 

I can create a different issue for this if you want, but Godot seems to be unable to load shared libraries and extensions. This includes the unwrapped version. (Testing shows this is already an issue and not a regression)

All of these files do exist, and this works fine on a non nix system.

```
ERROR: Can't open dynamic library: /home/game/Repos/Thrive/lib/debug/libthrive_extension_without_avx.so. Error: libstdc++.so.6: cannot open shared object file: No such file or directory.
   at: open_dynamic_library (drivers/unix/os_unix.cpp:896)
ERROR: Can't open GDExtension dynamic library: 'res://lib/thrive_extension.gdextension'.
   at: open_library (core/extension/gdextension.cpp:702)
ERROR: Error loading extension: 'res://lib/thrive_extension.gdextension'.
   at: load_extensions (core/extension/gdextension_manager.cpp:291)
```
