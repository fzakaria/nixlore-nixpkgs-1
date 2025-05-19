From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcpkg: 2025.02.14 -> 2025.04.09
Date: Mon, 19 May 2025 14:44:49 +0000
Message-ID: <393542.c2891307572@nixpkgs.nixlore.dev>
In-Reply-To: <393542@nixpkgs.nixlore.dev>
References: <393542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393542#issuecomment-2891307572
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge

> In this case we might as well delete everything that depends on imgui.
Upstream has had a semi-political stance about "imgui not requiring any
build systems", which is just not how this works. The majority of the
projects I came across, that consume imgui, consume it via Vcpkg's CMake
interface, which I interpret as evidence that (1) a standardized
interface is needed, (2) this interface is pretty much the only available.

I haven't notice imgui had no proper build system, so accounting for this I think the approach of providing our own script makes the most sense. Thanks for pointing this out.

> Yes. One downside to this (the reason I went for introducing the
explicit dependency) is this way we won't receive signal about our
CMakeLists missing out on new features (like SDL3 in this case), instead
we'll just silently build w/o those features.

Right now our users are missing both on vcpkg and imgui features.

I think a good solution would be to still use vcpkg source in imgui, but not use the vcpkg package from nix to get them. This would mean a de coupling between vcpkg and imgui which would completely prevent situation like today, and still provide the feature imgui users depends on. One would need to update imgui in a PR to provide new feature, but IMO that would be better for users in general.

I can open a PR to discuss this.

> I'm aware of the PR, so far it seemed more or less stalled, but if it
ever comes through we'll obviously upgrade to it

Sounds good.
