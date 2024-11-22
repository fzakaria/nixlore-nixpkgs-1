From: "Popax21" <Popax21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Fri, 22 Nov 2024 21:57:19 +0000
Message-ID: <309327.c2494934826@nixpkgs.nixlore.dev>
In-Reply-To: <309327@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#issuecomment-2494934826
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a member of the Everest API org (who maintains Everest / Olympus), I have a few minor nitpicks which would be nice to see addressed here (which are by no means required for this package to be functional though!):
 - Olympus.Sharp builds just fine using the `dotnet` CLI; as such using mono's MSBuild to build it should not be required, a vanilla `buildDotnetModule` should work as well.
 - Löve uses LuaJIT by default, so `lua51Packages` should probably be swapped for `luajitPackages`
 - there's no need to use 0x0ade's lua-subprocess fork; the standard NixOS `luajitPackages.lua-subprocess` suffices. The repository is mainly aimed at Windows compatibility (not a concern here), and adding a `.rockspec` (not required since Nix can already build it on its own)
 - MiniInstaller uses [Piton](https://github.com/Popax21/Piton), which is a custom .NET apphost which downloads the .NET runtime on-demand if needed. As such I would recommend adding `dotnet-runtime` to the FHS, otherwise Piton will download its own copy of the runtime.
 - Olympus reads its own version from a file called `version.txt`. It would probably be a good idea if your package could create this file as well.
 - (very nitpicky) the only part of Olympus which requires a FHS is launching MiniInstaller / Lönn, both of which is handled by Olympus.Sharp. As such it would suffice if you FHS-wrapped only Olympus.Sharp, and left the Löve frontend running as-is (switching this over has no direct advantages afaik, but thought I would still put this here).
 - if you can think of a generic, non-invasive way of bypassing the Steam launch issue upstream, please let me know, and I'll look into getting it merged
