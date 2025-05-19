From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcpkg: 2025.02.14 -> 2025.04.09
Date: Mon, 19 May 2025 15:03:41 +0000
Message-ID: <393542.c2891368661@nixpkgs.nixlore.dev>
In-Reply-To: <393542@nixpkgs.nixlore.dev>
References: <393542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393542#issuecomment-2891368661
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to force-push again because of the formatting check.

> I think a good solution would be to still use vcpkg source in imgui, but not use the vcpkg package from nix to get them. This would mean a de coupling between vcpkg and imgui

In this case I'd introduce an extra fixpoint at the top-level, something like `vcpkgForCmakeLists`, so that (1) it's automatically updated by r-ryantm, (2) that we ensure `override`s are still easy, and (3) we're not tempted to pin a hundred different revisions of vcpkg. We could also move all (package-specific) ports patches in a centralized way, instead of calling `vcpkg.overrideAttrs` in `implot`, `imgui`, and potentially others.

> I can open a PR to discuss this.

I'd be very grateful! It's obviously my responsibility for introducing the dependency in the first place, but I'm afraid I'm kind of slow...
