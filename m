From: "artificioh" <artificioh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atlauncher: Fails to launch Minecraft 1.20.6: GLFW Failed to detect any supported platform
Date: Tue, 09 Jul 2024 14:33:37 +0000
Message-ID: <319632.c2217898766@nixpkgs.nixlore.dev>
In-Reply-To: <319632@nixpkgs.nixlore.dev>
References: <319632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319632#issuecomment-2217898766
X-GitHub-Login: artificioh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed down the issue to the lib `xorg.libX11` not being able to dynamically load. I added it to `programs.nix-ld.libraries` while having nix-ld enabled as a workaround for myself. Additionally my mouse is always visible in front of the crosshair unless I also add `xorg.libXcursor`.

I have no idea if this issue exists under wayland.
