From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Mon, 08 Jul 2024 06:16:13 +0000
Message-ID: <324124.c2213112062@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-2213112062
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get that `installCheckPhase` runs post-install and is more useful for the reasons mentioned.
> 
> The frustrating thing here is, that we simplified the lingo to `build-system` and `dependencies`, only to move from `checkInputs` to `nativeCheckInputs`, and now to `nativeInstallCheckInputs`. I get that all of these bits and pieces have meaning, but we'll be dealing with the resulting churn for the next two releases at least.
> 
> And then there is the matter of [nix-community/nix-init#419](https://github.com/nix-community/nix-init/pull/419) 🫠

Build system and dependencies are essentially another layer on top. The underlying stdenv atttributes will always be needed for all other cases.

I think motivation at the time was consistency. Probably it was not given much thought.
