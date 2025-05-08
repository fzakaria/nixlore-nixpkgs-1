From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: SwarmUI
Date: Thu, 08 May 2025 14:17:34 +0000
Message-ID: <334872.c2863239521@nixpkgs.nixlore.dev>
In-Reply-To: <334872@nixpkgs.nixlore.dev>
References: <334872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334872#issuecomment-2863239521
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I started to build swarmui with nix:

https://gitlab.com/AsbjornOlling/swarmui-flake

I stopped again just now, when I realized that swarmui does a lot of dirty installation of its own at runtime.

Apparently it depends on comfyui to do the actual image generation. On first boot, swarmui will try to install comfyui with a provided shell script. See: https://github.com/mcmonkeyprojects/SwarmUI/blob/0.9.6-Beta/src/Core/Installation.cs#L185

I think the first step in building swarmui for nix is actually building comfyui for nix.
