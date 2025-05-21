From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: proton-ge
Date: Wed, 21 May 2025 19:58:49 +0000
Message-ID: <389657.c2899086424@nixpkgs.nixlore.dev>
In-Reply-To: <389657@nixpkgs.nixlore.dev>
References: <389657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389657#issuecomment-2899086424
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole purpose of Proton-GE's existence is to run inside Steam Runtime. Linking against the Runtime's libraries, not against your system's ones. Steam will start bubblewra and isolate all your games (native and Proton) from your system. And GloriousEggroll even had the trouble to help create UMU to replicate this behavior for non-Steam games. That's why you need Docker to build them.

Of course, you can orchestrate a docker/FHS build within Nix, or edit Steam's files to skip the runtime, but Nixpkgs doesn't seem like the appropriate place for such a project to live.

If you need Wine with new patches, patch Nixpkgs' Wine. Most of the patches from GE's Proton are available as separate patches in [Wine-TKG repo](https://github.com/Frogging-Family/wine-tkg-git). If you need examples, check [nix-gaming flake's wines](https://github.com/fufexan/nix-gaming/blob/master/pkgs/wine/default.nix).
