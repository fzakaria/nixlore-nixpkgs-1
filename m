From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlauncher: Fails to launch Minecraft 1.20.6: GLFW Failed to detect any supported platform
Date: Tue, 09 Jul 2024 14:43:59 +0000
Message-ID: <319632.c2217920836@nixpkgs.nixlore.dev>
In-Reply-To: <319632@nixpkgs.nixlore.dev>
References: <319632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319632#issuecomment-2217920836
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I narrowed down the issue to the lib `xorg.libX11` not being able to dynamically load. I added it to `programs.nix-ld.libraries` while having nix-ld enabled as a workaround for myself. Additionally my mouse is always visible in front of the crosshair unless I also add `xorg.libXcursor`.

Thanks for helping debug this, @anonymalek.

The package for ATLauncher has a function parameter called `additionalLibs`, could you try putting the libraries you mentioned within that? The syntax would look something like:
```nix
(atlauncher.override { additionalLibs = [ xorg.libX11 xorg.libXcursor ]; })
```

I would try this myself but I can't reproduce the error.

> I have no idea if this issue exists under wayland.

ATLauncher wouldn't run under Wayland at all (without `xwayland`) as with all GUI apps built with Java.
