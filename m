From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcpkg: 2025.02.14 -> 2025.04.09
Date: Mon, 12 May 2025 17:29:19 +0000
Message-ID: <393542.c2873389098@nixpkgs.nixlore.dev>
In-Reply-To: <393542@nixpkgs.nixlore.dev>
References: <393542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393542#issuecomment-2873389098
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> instead we should provide our own CMake build script and update it as 
we need it

Yes. One downside to this (the reason I went for introducing the 
explicit dependency) is this way we won't receive signal about our 
CMakeLists missing out on new features (like SDL3 in this case), instead 
we'll just silently build w/o those features.

> looking now upstream made the right choice to refuse the patch

Yes, except for the part they kept their CMakeLists non-relocatable, 
which is a bit sus from CMake point of view AFAIK. They're in their 
right though

> I think the imgui nix package shouldn't try to expose a CMake package 
when imgui upstream does not support it

In this case we might as well delete everything that depends on imgui. 
Upstream has had a semi-political stance about "imgui not requiring any 
build systems", which is just not how this works. The majority of the 
projects I came across, that consume imgui, consume it via Vcpkg's CMake 
interface, which I interpret as evidence that (1) a standardized 
interface is needed, (2) this interface is pretty much the only available.

>an active PR https://github.com/ocornut/imgui/pull/3027 to add CMake

I'm aware of the PR, so far it seemed more or less stalled, but if it 
ever comes through we'll obviously upgrade to it
